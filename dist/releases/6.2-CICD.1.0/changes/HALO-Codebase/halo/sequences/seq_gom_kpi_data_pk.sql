-- liquibase formatted sql
-- changeset HALO:1764328928642 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_kpi_data_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_kpi_data_pk.sql:null:d696a0f92d6e2e76a393be2c5f1bb82767a6809a:create

create sequence halo.seq_gom_kpi_data_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

