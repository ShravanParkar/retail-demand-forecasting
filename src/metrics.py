import numpy as np

def rmspe(actual, pred):
    return np.sqrt(np.mean(((actual - pred) / actual) ** 2))

def wape(actual, pred):
    return np.abs(actual - pred).sum() / actual.sum()

def mae(actual, pred):
    return np.mean(np.abs(actual - pred))
