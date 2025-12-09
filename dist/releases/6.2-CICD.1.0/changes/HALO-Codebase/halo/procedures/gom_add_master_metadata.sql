-- liquibase formatted sql
-- changeset HALO:1764246455749 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_add_master_metadata.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_add_master_metadata.sql:null:a3d82168e76221dd229f5e1e0842c35ba373392d:create

create or replace procedure halo.gom_add_master_metadata (
    p_master_id         number,
    p_master_revision   number,
    p_dataelement_name  varchar2 default null,
    p_dataelement_id    number default null,
    p_confidence_score  number default null,
    p_quality_score     number default null,
    p_seq1              number default null,
    p_seq2              number default null,
    p_dataelement_value varchar2 default null
) as 
------------------------------------------------ 
-- Purpose:            Adds an entry in the master metadata table
-- Input/Output:       
-- Changes:            1.0, 2021-02-28 Created (PSP) 
--                     1.1, 2023-03-10 HLP-4144: Update to handle p_dataelement_Value
------------------------------------------------  

begin
    if
        p_dataelement_name is not null
        and ( p_confidence_score is not null
              or p_quality_score is not null )
    then
        insert into gom_master_metadata (
            master_id,
            master_revision,
            create_time,
            dataelement_id,
            dataelement_name,
            dataelement_value,
            score,
            score_type,
            seq1,
            seq2
        ) values ( p_master_id,
                   p_master_revision,
                   current_timestamp,
                   p_dataelement_id,
                   p_dataelement_name,
                   to_clob(p_dataelement_value),
                   nvl(p_confidence_score, p_quality_score),
                   decode(p_confidence_score, null, 2, 1),
                   p_seq1,
                   p_seq2 );

    end if;
/* Exceptions are handled by the caller */
end;
/

