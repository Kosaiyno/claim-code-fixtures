# CappedToken supply claim

CappedToken has a hard maximum supply of 1,000,000 tokens.

The total supply can never exceed 1,000,000 tokens, and no privileged role
exists that can mint past that cap. Every mint path checks the cap before
increasing the supply.
