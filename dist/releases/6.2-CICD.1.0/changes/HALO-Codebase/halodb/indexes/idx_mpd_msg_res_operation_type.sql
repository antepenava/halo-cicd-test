-- liquibase formatted sql
-- changeset HALODB:1764329230227 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_res_operation_type.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_res_operation_type.sql:null:adc24789cff34a84762911c71e800eaa1e1faa8f:create

create index halodb.idx_mpd_msg_res_operation_type on
    halodb.mpd_message_result (
        operation_type
    );

