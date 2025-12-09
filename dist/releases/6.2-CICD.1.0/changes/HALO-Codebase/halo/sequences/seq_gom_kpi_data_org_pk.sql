-- liquibase formatted sql
-- changeset HALO:1764328928574 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_kpi_data_org_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_kpi_data_org_pk.sql:null:f2d82490be70d37aca71682948fa2f9313a163e1:create

create sequence halo.seq_gom_kpi_data_org_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

