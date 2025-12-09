-- liquibase formatted sql
-- changeset HALO:1764328918897 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_search_configuration_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_search_configuration_seq.sql:null:277df54bccf3711ca4fc7d6cd8171456fa17eb4a:create

create sequence halo.gom_search_configuration_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

