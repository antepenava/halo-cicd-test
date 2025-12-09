-- liquibase formatted sql
-- changeset HALO:1764328982805 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\imdrf_x_collection.sql
-- sqlcl_snapshot src/database/halo/synonyms/imdrf_x_collection.sql:null:560d3962aa6d7623b8b4559db36ccecf2c567e7a:create

create or replace editionable synonym halo.imdrf_x_collection for halodb.vw_imdrf_x_collection;

