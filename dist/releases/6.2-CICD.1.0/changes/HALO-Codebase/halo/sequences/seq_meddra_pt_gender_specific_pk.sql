-- liquibase formatted sql
-- changeset HALO:1764328936164 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_pt_gender_specific_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_pt_gender_specific_pk.sql:null:2fdc981b1eb52976da2b68ea8a116a9f07dd4e4f:create

create sequence halo.seq_meddra_pt_gender_specific_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

