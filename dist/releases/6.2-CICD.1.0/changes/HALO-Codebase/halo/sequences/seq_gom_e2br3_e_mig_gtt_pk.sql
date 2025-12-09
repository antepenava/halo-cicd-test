-- liquibase formatted sql
-- changeset HALO:1764328927036 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_e_mig_gtt_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_e_mig_gtt_pk.sql:null:9eab79661145f0cdee698efc4e9439ec0042f9a0:create

create sequence halo.seq_gom_e2br3_e_mig_gtt_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

