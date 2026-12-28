def odd_positions(items):
  res = []
  for i in range(len(items)):
    if i%2==1:
      res.append(items[i])
  return res
