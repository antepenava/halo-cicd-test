-- liquibase formatted sql
-- changeset HALO:1764328933196 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_wf_tasks_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_wf_tasks_pk.sql:null:9e7e54fa60eb09be6b07ea9d3f5bca177cf942f0:create

create sequence halo.seq_gom_wf_tasks_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

