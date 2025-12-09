-- liquibase formatted sql
-- changeset HALO:1764328924870 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_dev_similar_incidents_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_dev_similar_incidents_pk.sql:null:6d3da68e3d30784dcb7fbf7bb1a59721dcf72a84:create

create sequence halo.seq_gom_dev_similar_incidents_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

