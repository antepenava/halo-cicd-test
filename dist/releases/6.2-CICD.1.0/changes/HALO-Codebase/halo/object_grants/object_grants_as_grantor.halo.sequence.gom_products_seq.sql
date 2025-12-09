-- liquibase formatted sql
-- changeset HALO:1764324644861 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_products_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_products_seq.sql:null:b9f8a338ef97d0cd929822bf839d10e914afc78c:create

grant alter on halo.gom_products_seq to halodb;

grant select on halo.gom_products_seq to halodb;

-- grant select on halo.gom_products_seq to insiferoot;

