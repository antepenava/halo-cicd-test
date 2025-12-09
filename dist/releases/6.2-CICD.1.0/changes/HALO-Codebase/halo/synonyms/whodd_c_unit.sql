-- liquibase formatted sql
-- changeset HALO:1764329006577 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_unit.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_unit.sql:null:796f5b7ceef87747df0e372ff249d24f08f2ffce:create

create or replace editionable synonym halo.whodd_c_unit for halodb.vw_whodd_c_unit;

