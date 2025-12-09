-- liquibase formatted sql
-- changeset HALO:1764328926384 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_d_10_8_r_substance_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_d_10_8_r_substance_delete_log_pk.sql:null:502aec1b512d0fc53eb099286f202e23495d3ada:create

create sequence halo.seq_gom_e2br3_d_10_8_r_substance_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

