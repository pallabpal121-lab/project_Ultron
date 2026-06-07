class CounterModel:
    def __init__(self, width):
        self.width = width
        self.mask = (1 << width) - 1
        self.value = 0

    def apply_reset(self):
        self.value = 0

    def tick(self, reset):
        if reset:
            self.value = 0
        else:
            self.value = (self.value + 1) & self.mask
        return self.value
