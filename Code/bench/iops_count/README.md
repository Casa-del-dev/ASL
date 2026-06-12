We count explicit:

- arithmetic operations
- logic operations
- shift operations
- loop increments, e.g. i++
- scalar/pointer updates that are explicitly written, e.g. out_ptr += size

Count:

- explicit arithmetic / logic / shifts
- loop increments
- crypto-state operations
- vector ops × lane count

Do **not** count:

- address arithmetic from array indexing
- pointer increments used only for indexing
- comparisons / branches
- loads, stores, assignments
- malloc/free/memcpy
