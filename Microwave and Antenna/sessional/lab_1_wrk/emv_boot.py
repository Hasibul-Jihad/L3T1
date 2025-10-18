# -*- coding: utf-8 -*-

import empro.toolkit.adv as adv

def main():
	path=r"E:/L3T1/Microwave and Antenna/sessional/lab_1_wrk"
	lib=r"lab_1_lib"
	subst=r"lab_1_lib/substrate1.subst"
	substlib=r"lab_1_lib"
	substname=r"substrate1"
	cell=r"lab_1"
	view=r"layout"
	libS3D=r"simulation/lab_1_lib/lab_1/_3%D%Viewer/extra/0/proj_libS3D.xml"
	varDictionary={}
	exprDictionary={}
	adv.loadDesign(path=path, lib=lib, subst=subst, substlib=substlib, substname=substname, cell=cell, view=view, libS3D=libS3D, var_dict=varDictionary, expr_dict=exprDictionary)
