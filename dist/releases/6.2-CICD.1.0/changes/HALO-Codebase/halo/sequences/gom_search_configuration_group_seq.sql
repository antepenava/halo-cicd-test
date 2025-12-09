-- liquibase formatted sql
-- changeset HALO:1764328918846 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_search_configuration_group_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_search_configuration_group_seq.sql:null:13694ac7d9cecddd658907617655dcf985dd8284:create

create sequence halo.gom_search_configuration_group_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

