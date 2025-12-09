-- liquibase formatted sql
-- changeset HALO:1764328926451 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_d_10_8_r_substance_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_d_10_8_r_substance_pk.sql:null:b8eaef8e9c676141c35ddd66f127f7ea57948ce8:create

create sequence halo.seq_gom_e2br3_d_10_8_r_substance_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

