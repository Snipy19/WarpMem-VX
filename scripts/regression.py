"""Run native XSim regression from a Vivado command prompt."""
import subprocess, pathlib, sys, re, json
root=pathlib.Path(__file__).resolve().parents[1]
work=root/'regression_build'; work.mkdir(exist_ok=True)
def run(args):
 p=subprocess.run(args,cwd=work,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,shell=sys.platform=='win32'); return p
p=run(['xvlog','-sv',*[str(root/f) for f in ['rtl/memory_bank.sv','rtl/banked_memory.sv','tb/tb_native.sv']]])
if p.returncode: sys.exit(p.stdout)
results=[]
for mutation in range(3):
 snap=f'mem{mutation}'; p=run(['xelab','tb_native','-generic_top',f'MUTATION={mutation}','-s',snap]);
 if p.returncode: sys.exit(p.stdout)
 for seed in range(1, int(sys.argv[1])+1 if len(sys.argv)>1 else 6):
  p=run(['xsim',snap,'-testplusarg',f'SEED={seed}','-runall']); (root/'reports'/f'm{mutation}_s{seed}.log').write_text(p.stdout)
  passed=p.returncode==0 and bool(re.search(r'PASS checked=',p.stdout)); detected=bool(re.search(r'Mismatch port=',p.stdout)); results.append(dict(mutation=mutation,seed=seed,passed=passed,detected=detected,expected=passed if mutation==0 else detected and not passed))
(root/'reports'/'rtl_regression.json').write_text(json.dumps(results,indent=2)); print(json.dumps(results,indent=2)); sys.exit(not all(r['expected'] for r in results))
