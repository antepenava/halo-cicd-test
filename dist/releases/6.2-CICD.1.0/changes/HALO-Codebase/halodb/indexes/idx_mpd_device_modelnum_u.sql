-- liquibase formatted sql
-- changeset HALODB:1764329220016 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_modelnum_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_modelnum_u.sql:null:047c69f15f068fd318c21179e1935481bbe25868:create

create index halodb.idx_mpd_device_modelnum_u on
    halodb.mpd_device ( upper(model_num) );

