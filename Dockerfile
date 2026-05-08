FROM dperson/samba

# Create shared directory
RUN mkdir -p /shared && chmod 777 /shared

# Default command:
# - create users
# - create Samba share
CMD [ \
  "-u", "alice;changeme123", \
  "-u", "bob;changeme456", \
  "-u", "carol;changeme789", \
  "-s", "data;/shared;yes;no;yes;alice,bob,carol" \
]