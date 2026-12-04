def available(stock, requested):
    if stock < 0 or requested < 0:
        raise ValueError('Negative quantity')
    return requested <= stock
