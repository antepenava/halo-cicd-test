-- liquibase formatted sql
-- changeset HALODB:1764329251482 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_sg_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_sg_id.sql:null:a8819cb35993ecd7f003031661bcf1d86cc20c96:create

create unique index halodb.idx_sg_id on
    halodb.sg (
        id
    );

