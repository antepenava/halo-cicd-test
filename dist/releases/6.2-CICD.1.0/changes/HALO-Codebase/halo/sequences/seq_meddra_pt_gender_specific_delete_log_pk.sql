-- liquibase formatted sql
-- changeset HALO:1764328936108 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_pt_gender_specific_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_pt_gender_specific_delete_log_pk.sql:null:1d5828a6de56acbebcae223da2ba1a5c699fd62e:create

create sequence halo.seq_meddra_pt_gender_specific_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

