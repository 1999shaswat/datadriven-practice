def is_valid_ipv4(ip: str) -> bool:
  # trim/strip
  # dot split = 4
  # string rep = int rep
  # bw 0 - 255
  if ip != ip.strip():
    return False
  
  vals = ip.split(".")
  
  if len(vals) != 4:
    return False
  
  try:
    ivals = [int(v) for v in vals]
    svals = [str(v) for v in ivals]
    if vals != svals:
      return False
    res = sum(0 <= v < 256 for v in ivals)
    if res<4:
      return False
  except:
    return False
  
  return True
