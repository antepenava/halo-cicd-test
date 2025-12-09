-- liquibase formatted sql
-- changeset HALODB:1764329098122 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_master_x_keyw_ctx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_master_x_keyw_ctx1.sql:null:37fb3d4b34c2993c272c9e7314a9f57b7691ee9e:create

create index halodb.gom_process_master_x_keyw_ctx1 on
    halodb.gom_process_master_x_keywords (
        context
    )
        indextype is ctxsys.context;

