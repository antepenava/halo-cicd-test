-- liquibase formatted sql
-- changeset HALO:1764328973429 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_orgentities.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_orgentities.sql:null:065ab6509af24dcdaf9b627a52da8792d02d7e6e:create

create or replace editionable synonym halo.gom_orgentities for halodb.vw_gom_orgentities;

