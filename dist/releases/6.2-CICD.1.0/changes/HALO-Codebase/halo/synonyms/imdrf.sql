-- liquibase formatted sql
-- changeset HALO:1764328982509 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\imdrf.sql
-- sqlcl_snapshot src/database/halo/synonyms/imdrf.sql:null:bb354561679327d3d2afbd5703c3135df7c6ca0e:create

create or replace editionable synonym halo.imdrf for halodb.vw_imdrf;

