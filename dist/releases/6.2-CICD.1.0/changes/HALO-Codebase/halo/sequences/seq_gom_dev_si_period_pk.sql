-- liquibase formatted sql
-- changeset HALO:1764328924741 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_dev_si_period_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_dev_si_period_pk.sql:null:6590727aff81228b8649379889c86f8f605fdc5a:create

create sequence halo.seq_gom_dev_si_period_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

