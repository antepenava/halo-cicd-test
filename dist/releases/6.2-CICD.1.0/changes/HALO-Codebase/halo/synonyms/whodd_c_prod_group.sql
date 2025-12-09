-- liquibase formatted sql
-- changeset HALO:1764329005569 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_prod_group.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_prod_group.sql:null:7461b47a67eab841d20bad7fae1e922266858cca:create

create or replace editionable synonym halo.whodd_c_prod_group for halodb.vw_whodd_c_prod_group;

