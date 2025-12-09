-- liquibase formatted sql
-- changeset HALO:1764328920059 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_wf_tasks_sortorder_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_wf_tasks_sortorder_seq.sql:null:6fd04ffb498355ea6d36db462a9e953d30457147:create

create sequence halo.gom_wf_tasks_sortorder_seq minvalue 10000 maxvalue 9999999999 increment by 1 /* start with n */ nocache noorder nocycle
nokeep noscale global;

