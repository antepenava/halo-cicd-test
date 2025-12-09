-- liquibase formatted sql
-- changeset HALO:1764329053292 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_icsr_notes_json.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_icsr_notes_json.sql:null:a14b15b9a223cef31472845f570beaeffe3955a9:create

create or replace force editionable view halo.view_gom_icsr_notes_json (
    icsr_id,
    vid,
    vtext,
    vscore,
    vcategory,
    vtype,
    vtraitsname,
    vtraitsscore,
    beginoffset,
    vattrtype,
    vattrtext
) as
    select
        gi.master_id icsr_id,
        dat.vid,
        dat.vtext,
        dat.vscore,
        dat.vcategory,
        dat.vtype,
        dat.vtraitsname,
        dat.vtraitsscore,
        dat.beginoffset,
        dat.vattrtype,
        dat.vattrtext
    from
        gom_e2br3_h gi,
        json_table ( gi.h_1_comprehend, '$.Entities[*]'
                columns (
                    vid number ( 10 ) path '$.Id',
                    beginoffset number ( 10 ) path '$.BeginOffset',
                    vtext varchar2 ( 255 ) path '$.Text',
                    vscore varchar2 ( 255 ) path '$.Score',
                    vcategory varchar2 ( 255 ) path '$.Category',
                    vtype varchar2 ( 255 ) path '$.Type',
                    nested path '$.Traits[*]'
                        columns (
                            vtraitsname varchar2 ( 255 ) path '$.Name',
                            vtraitsscore varchar2 ( 255 ) path '$.Score'
                        ),
                    nested path '$.Attributes[*]'
                        columns (
                            vattrtype varchar2 ( 255 ) path '$.Type',
                            vattrtext varchar2 ( 255 ) path '$.Text'
                        )
                )
            )
        dat
    order by
        vid asc;

