unholyc src/ out/ -Iinclude/
mkdir -p build
for f in $(find out -name '*.cc'); do
  c++ -std=c++17 -c "$f" -Iout -Iinclude -I"$HOME/.local/include" -Wno-deprecated \
      -o "build/$(basename "${f%.cc}").o" --embed-dir="shader/"
done
ar rcs libbogel.a build/*.o

