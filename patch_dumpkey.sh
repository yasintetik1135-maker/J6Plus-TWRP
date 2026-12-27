#!/bin/sh
echo "=== DUMPKEY_JAR / DumpPublicKey yamalaniyor ==="
sed -i 's|$(DUMPKEY_JAR).*|true; touch $@|g' build/make/core/Makefile
sed -i 's|java -jar.*DUMPKEY_JAR.*|true; touch $@|g' build/make/core/Makefile
grep -n "DUMPKEY_JAR\|DumpPublicKey" build/make/core/Makefile || true
