-- liquibase formatted sql
-- changeset HALO:1764329053059 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_h.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_h.sql:null:ee58c0b8bb6cab0130b239b53289fdc04b686af4:create

create or replace force editionable view halo.view_gom_e2br3_h (
    id,
    master_id,
    revision,
    seq_num,
    h_1,
    h_1_comprehend,
    h_2,
    h_4,
    case_ser_calculated,
    additional_notes
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.h_1,
        src.h_1_comprehend,
        src.h_2,
        src.h_4,
        case
            when (
                select
                    count(1)
                from
                    gom_e2br3_e e
                where
                    ( e.e_i_3_2a = 'true'
                      or e.e_i_3_2b = 'true'
                      or e.e_i_3_2c = 'true'
                      or e.e_i_3_2d = 'true'
                      or e.e_i_3_2e = 'true'
                      or e.e_i_3_2f = 'true' )
                    and e.master_id = src.master_id
                    and e.revision = src.revision
            ) > 0 then
                'Serious'
            else
                'Non-serious'
        end as case_ser_calculated,
        src.additional_notes
    from
        gom_e2br3_h src;

