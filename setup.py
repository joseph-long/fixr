"""Bundle libxrif in the fixr wheel

The library is loaded through ctypes rather than the Python C API, so a wheel is specific
to a platform but not to a Python version or ABI, and is tagged py3-none-<platform>.
"""
import sys

from setuptools import setup
from setuptools.command.bdist_wheel import bdist_wheel
from setuptools.dist import Distribution


class BinaryDistribution(Distribution):
    """Distribution with a platform-specific library, installed to platlib"""
    def has_ext_modules(self):
        return True


class PlatformWheel(bdist_wheel):
    """Wheel for any Python 3 on the build platform"""
    def get_tag(self):
        return "py3", "none", super().get_tag()[2]


setup(
    package_data={"fixr": ["libxrif.dylib" if sys.platform == "darwin" else "libxrif.so"]},
    distclass=BinaryDistribution,
    cmdclass={"bdist_wheel": PlatformWheel},
)
