import os

def load_specs(yaml_path=None):
    if yaml_path is None:
        # Resolve path relative to this script
        here = os.path.dirname(os.path.abspath(__file__))
        yaml_path = os.path.join(here, "../specs/analog_specs.yaml")
        
    specs = {}
    stack = [specs]
    indents = [-1]
    
    with open(yaml_path, 'r') as f:
        for line in f:
            stripped = line.strip()
            if not stripped or stripped.startswith('#'):
                continue
                
            # Count leading indentation spaces
            indent = len(line) - len(line.lstrip())
            
            # Pop stack while current indentation is less than or equal to stack top
            while indent <= indents[-1]:
                stack.pop()
                indents.pop()
                
            if ':' in stripped:
                parts = stripped.split(':', 1)
                key = parts[0].strip()
                val = parts[1].split('#', 1)[0].strip()
                
                if not val:
                    # Nested section header
                    new_dict = {}
                    stack[-1][key] = new_dict
                    stack.append(new_dict)
                    indents.append(indent)
                else:
                    # Value leaf
                    try:
                        if val.lower() == 'true':
                            parsed = True
                        elif val.lower() == 'false':
                            parsed = False
                        elif '.' in val or 'e' in val.lower() or '-' in val:
                            parsed = float(val)
                        else:
                            parsed = int(val)
                    except ValueError:
                        parsed = val
                    stack[-1][key] = parsed
                    
    return specs

if __name__ == "__main__":
    import pprint
    pprint.pprint(load_specs())
