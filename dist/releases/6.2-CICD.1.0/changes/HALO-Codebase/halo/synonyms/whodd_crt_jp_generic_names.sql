-- liquibase formatted sql
-- changeset HALO:1764329007553 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_crt_jp_generic_names.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_crt_jp_generic_names.sql:null:9a6e9d588aa8fce588a513705c8073259150573d:create

create or replace editionable synonym halo.whodd_crt_jp_generic_names for halodb.vw_whodd_crt_jp_generic_names;

