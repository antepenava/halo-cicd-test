-- liquibase formatted sql
-- changeset HALO:1764328961644 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdnct_x_collection.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdnct_x_collection.sql:null:59d8cd1d741cc48f7e94681890ba83f707e8772a:create

create or replace editionable synonym halo.gmdnct_x_collection for halodb.vw_gmdnct_x_collection;

