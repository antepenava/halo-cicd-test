-- liquibase formatted sql
-- changeset HALO:1764328928778 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_kpi_data_tasks_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_kpi_data_tasks_pk.sql:null:c4653b9656dcb34b7a4fe8101d6feaafcf92e810:create

create sequence halo.seq_gom_kpi_data_tasks_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

