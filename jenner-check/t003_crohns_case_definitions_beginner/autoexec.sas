options obs=100; /* cap input rows for the captured run */

/* Mock stand-in for the CMS SynPUF files the script reads from the synth library. */
libname synth ".";

data synth.carrier_sample_1a;
  length desynpuf_id $5 clm_id $8 icd9_dgns_cd_1-icd9_dgns_cd_10 $5;
  format clm_from_dt clm_thru_dt date9.;
  informat clm_from_dt clm_thru_dt yymmdd10.;
  input desynpuf_id clm_id clm_from_dt clm_thru_dt icd9_dgns_cd_1-icd9_dgns_cd_3;
  datalines;
P006A CA000 2008-07-21 2008-07-21 V7231 4280 V7231
P004A CA001 2008-02-14 2008-02-14 5569 4019 4280
P002A CA002 2008-11-21 2008-11-21 . 4280 5569
P001A CA003 2010-03-10 2010-03-10 V7231 5560 .
P003A CA004 2008-10-19 2008-10-19 . V7231 .
P001A CA005 2010-04-16 2010-04-16 . 25000 78900
P006A CA006 2009-04-26 2009-04-26 5569 5560 25000
P008A CA007 2009-10-03 2009-10-03 4019 25000 78900
P007A CA008 2008-11-03 2008-11-03 . . .
P006A CA009 2009-12-12 2009-12-12 . . 5551
P005A CA010 2009-12-22 2009-12-22 5560 . .
P008A CA011 2009-12-13 2009-12-13 . 78900 4280
P002A CA012 2009-01-07 2009-01-07 . 5569 78900
P002A CA013 2008-08-13 2008-08-13 5559 . .
;
run;

data synth.carrier_sample_1b;
  length desynpuf_id $5 clm_id $8 icd9_dgns_cd_1-icd9_dgns_cd_10 $5;
  format clm_from_dt clm_thru_dt date9.;
  informat clm_from_dt clm_thru_dt yymmdd10.;
  input desynpuf_id clm_id clm_from_dt clm_thru_dt icd9_dgns_cd_1-icd9_dgns_cd_3;
  datalines;
P005A CB000 2010-07-12 2010-07-12 . 5569 5559
P003A CB001 2008-11-08 2008-11-08 4280 5560 4019
P009A CB002 2009-10-19 2009-10-19 5559 . 4280
P001A CB003 2009-11-26 2009-11-26 . 4019 5589
P007A CB004 2008-04-03 2008-04-03 . 5551 5550
P002A CB005 2008-10-05 2008-10-05 25000 . 5569
P007A CB006 2008-11-09 2008-11-09 . . 5551
P008A CB007 2009-08-16 2009-08-16 5559 25000 .
P008A CB008 2010-03-17 2010-03-17 V7231 V7231 .
P009A CB009 2009-11-03 2009-11-03 . 25000 .
;
run;

data synth.inpatient_sample_1;
  length desynpuf_id $5 clm_id $8 icd9_dgns_cd_1-icd9_dgns_cd_10 $5;
  format clm_from_dt clm_thru_dt date9.;
  informat clm_from_dt clm_thru_dt yymmdd10.;
  length hcpcs_cd_1-hcpcs_cd_45 $5;
  input desynpuf_id clm_id clm_from_dt clm_thru_dt icd9_dgns_cd_1-icd9_dgns_cd_3;
  datalines;
P006A IP000 2008-09-18 2008-09-18 . 5569 .
P004A IP001 2008-07-24 2008-07-24 . 78900 5550
P001A IP002 2009-08-09 2009-08-09 4280 . 25000
P006A IP003 2008-04-04 2008-04-04 5569 78900 .
P001A IP004 2009-11-12 2009-11-12 . 5589 4019
P004A IP005 2009-03-14 2009-03-14 . 4019 5551
P003A IP006 2008-03-01 2008-03-01 78900 . 4280
P008A IP007 2010-06-05 2010-06-05 5559 5589 5559
;
run;

data synth.outpatient_sample_1;
  length desynpuf_id $5 clm_id $8 icd9_dgns_cd_1-icd9_dgns_cd_10 $5;
  format clm_from_dt clm_thru_dt date9.;
  informat clm_from_dt clm_thru_dt yymmdd10.;
  input desynpuf_id clm_id clm_from_dt clm_thru_dt icd9_dgns_cd_1-icd9_dgns_cd_3;
  datalines;
P007A OP000 2008-04-01 2008-04-01 5560 4280 V7231
P007A OP001 2008-01-24 2008-01-24 78900 . .
P009A OP002 2009-09-05 2009-09-05 V7231 78900 .
P001A OP003 2008-03-05 2008-03-05 5551 . V7231
P009A OP004 2010-08-26 2010-08-26 . . 5569
P005A OP005 2008-02-17 2008-02-17 5550 . .
P008A OP006 2009-10-17 2009-10-17 . 5560 V7231
P008A OP007 2010-04-23 2010-04-23 5560 . .
P004A OP008 2009-03-14 2009-03-14 78900 5589 5551
P004A OP009 2010-05-26 2010-05-26 5559 . .
P006A OP010 2008-05-05 2008-05-05 . 5551 78900
P003A OP011 2010-04-06 2010-04-06 . . 4019
;
run;

data synth.beneficiary2008_sample_1;
  length desynpuf_id $5;
  format bene_birth_dt bene_death_dt date9.;
  informat bene_birth_dt bene_death_dt yymmdd10.;
  input desynpuf_id bene_birth_dt bene_death_dt bene_race_cd bene_sex_ident_cd;
  datalines;
P001A 1940-01-15 . 1 1
P002A 1943-02-15 . 2 2
P003A 1946-03-15 . 3 1
P004A 1949-04-15 2010-06-15 1 2
P005A 1952-05-15 . 2 1
P006A 1955-06-15 . 3 2
P007A 1958-07-15 . 1 1
P008A 1961-08-15 . 2 2
P010A 1967-01-15 . 1 2
P011A 1970-02-15 . 2 1
P012A 1973-03-15 . 3 2
;
run;

data synth.beneficiary2009_sample_1;
  length desynpuf_id $5;
  format bene_birth_dt bene_death_dt date9.;
  informat bene_birth_dt bene_death_dt yymmdd10.;
  input desynpuf_id bene_birth_dt bene_death_dt bene_race_cd bene_sex_ident_cd;
  datalines;
P001A 1940-01-15 . 1 1
P002A 1943-02-15 . 2 2
P003A 1946-03-15 . 3 1
P004A 1949-04-15 2010-06-15 1 2
P005A 1952-05-15 . 2 1
P006A 1955-06-15 . 3 2
P007A 1958-07-15 . 1 1
P008A 1961-08-15 . 2 2
P009A 1964-09-15 2010-06-15 3 1
P010A 1967-01-15 . 1 2
P011A 1970-02-15 . 2 1
P012A 1973-03-15 . 3 2
;
run;

data synth.beneficiary2010_sample_1;
  length desynpuf_id $5;
  format bene_birth_dt bene_death_dt date9.;
  informat bene_birth_dt bene_death_dt yymmdd10.;
  input desynpuf_id bene_birth_dt bene_death_dt bene_race_cd bene_sex_ident_cd;
  datalines;
P001A 1940-01-15 . 1 1
P002A 1943-02-15 . 2 2
P003A 1946-03-15 . 3 1
P004A 1949-04-15 2010-06-15 1 2
P005A 1952-05-15 . 2 1
P006A 1955-06-15 . 3 2
P007A 1958-07-15 . 1 1
P008A 1961-08-15 . 2 2
P009A 1964-09-15 2010-06-15 3 1
P010A 1967-01-15 . 1 2
P011A 1970-02-15 . 2 1
P012A 1973-03-15 . 3 2
;
run;

data synth.ndc_product;
  length productid $4 nonproprietaryname proprietaryname $40 pharm_classes $100;
  infile datalines dlm='|' dsd;
  input productid nonproprietaryname proprietaryname pharm_classes;
  datalines;
A1|MESALAMINE|ASACOL|AMINOSALICYLATE [EPC],AMINOSALICYLIC ACIDS [CS]
A2|PREDNISONE|DELTASONE|CORTICOSTEROID [EPC],CORTICOSTEROID HORMONE RECEPTOR AGONISTS [MOA]
A3|METHOTREXATE SODIUM|TREXALL|FOLATE ANALOG [EPC]
A4|AZATHIOPRINE|IMURAN|PURINE ANTIMETABOLITE [EPC]
A5|INFLIXIMAB|REMICADE|TUMOR NECROSIS FACTOR BLOCKER [EPC]
A6|ADALIMUMAB|HUMIRA|TUMOR NECROSIS FACTOR BLOCKER [EPC]
A7|AMOXICILLIN|AMOXIL|PENICILLIN-CLASS ANTIBACTERIAL [EPC]
A8|AZITHROMYCIN|ZITHROMAX|MACROLIDE ANTIBACTERIAL [EPC],MYCIN
;
run;

data synth.ndc_package;
  length productid $4 ndcpackagecode $13;
  input productid ndcpackagecode;
  datalines;
A1 01001-0110-01
A2 02002-0220-01
A3 03003-0330-01
A4 04004-0440-01
A5 05005-0550-01
A6 06006-0660-01
A7 07007-0770-01
A8 08008-0880-01
;
run;

data synth.prescription_sample_1;
  length desynpuf_id $5 prod_srvc_id $11;
  format srvc_dt date9.;
  informat srvc_dt yymmdd10.;
  input desynpuf_id srvc_dt prod_srvc_id;
  datalines;
P002A 2009-02-24 06006066001
P003A 2009-09-15 01001011001
P004A 2009-06-17 01001011001
P005A 2010-02-04 05005055001
P007A 2008-02-09 04004044001
P003A 2008-05-25 01001011001
P002A 2010-05-13 07007077001
P002A 2010-06-03 08008088001
P003A 2010-03-14 01001011001
P001A 2008-11-03 05005055001
P007A 2008-10-08 05005055001
P001A 2008-08-01 05005055001
P003A 2009-10-05 07007077001
P001A 2008-03-09 04004044001
P001A 2008-05-21 03003033001
P003A 2009-08-17 04004044001
P006A 2009-06-26 03003033001
P001A 2008-01-01 05005055001
P006A 2010-08-08 04004044001
P004A 2010-11-14 02002022001
P006A 2010-07-17 08008088001
P003A 2008-06-07 04004044001
P007A 2009-06-02 03003033001
P007A 2008-02-21 03003033001
;
run;
