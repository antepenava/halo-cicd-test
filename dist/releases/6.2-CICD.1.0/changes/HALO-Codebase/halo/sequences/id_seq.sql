-- liquibase formatted sql
-- changeset HALO:1764328920262 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\id_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/id_seq.sql:null:eaf73043c25fd511ec358b5d8f2e88b402da738d:create

create sequence halo.id_seq minvalue 1 maxvalue 10000000 increment by 1 /* start with n */ nocache noorder cycle nokeep noscale global
;

