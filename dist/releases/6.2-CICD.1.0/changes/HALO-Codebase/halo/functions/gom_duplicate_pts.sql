-- liquibase formatted sql
-- changeset HALO:1764243458513 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_duplicate_pts.sql
-- sqlcl_snapshot src/database/halo/functions/gom_duplicate_pts.sql:null:13cca247b5b97fc37d4bb31ed1b207c839df09b8:create

create or replace function halo.gom_duplicate_pts (
    p_master_id      in number,
    p_selection_type in varchar2
) return numval1_array
    pipelined
is
  ------------------------------------------------ 
  -- Purpose:           This is a pipelined funtion to return PT_CODE of duplicate pt's present in TERM_LEVEL_X_COLLECTION table for validation warnings.
  -- Input/Output:      p_master_id,P_SELECTION_TYPE
  -- Version:           1.0, 2025-04-07 
  -- Changes:           1.0, Created (DH) 

  ------------------------------------------------ 
    cursor l_pts is
    select
            listagg(distinct name, ',') within group(
            order by
                name
            )
            || ' '
            || '('
            || code
            || ')'
    from
        (
            select
                to_char(mx.pt_code) as code,
                mx.pt_name          as name
            from
                     meddra_full mx
                join term_level_x_collection tx on tx.meddra_version = mx.meddra_version
                                                   and tx.language_code = mx.language_code
                                                   and ( ( tx.term_level = 'SOC'
                                                           and tx.code = mx.soc_code )
                                                         or ( tx.term_level = 'HLGT'
                                                              and tx.code = mx.hlgt_code )
                                                         or ( tx.term_level = 'HLT'
                                                              and tx.code = mx.hlt_code )
                                                         or ( tx.term_level = 'PT'
                                                              and tx.code = mx.pt_code ) )
                                                   and tx.path = mx.soc_code
            where
                    tx.collection_id = p_master_id
                and tx.collection_revision = gom_current_prec_revision(tx.collection_id)
                and tx.selection_type = p_selection_type
                and mx.llt_code = mx.pt_code
            union all
            select
                tr1.code      as code,
                tr1.term_name as name
            from
                     term_level_x_collection tr
                join term_level_x_collection tr1 on tr1.collection_id = (
                    case
                        when regexp_like ( tr.code,
                                           '^[0-9]+$' ) then
                            to_number(tr.code)
                        else
                            null
                    end
                )
            where
                tr.term_level in ( 'CMQ', 'SMQ' )
                and tr.selection_type = p_selection_type
            start with
                tr.collection_id in (
                    select
                        code
                    from
                        term_level_x_collection
                    where
                            collection_id = p_master_id
                        and tr.collection_revision = gom_current_prec_revision(tr.collection_id)
                        and term_level in ( 'CMQ', 'SMQ' )
                )
            connect by prior (
                    case
                        when regexp_like ( tr.code,
                                           '^[0-9]+$' ) then
                            to_number(tr.code)
                        else
                            null
                    end
                ) = tr.collection_id
                       and tr.term_level in ( 'CMQ', 'SMQ' )
            union all
            select
                tr.code      as code,
                tr.term_name as name
            from
                term_level_x_collection tr
            where
                    tr.term_level = 'PT'
                and tr.selection_type = p_selection_type
                and tr.collection_id in (
                    select
                        code
                    from
                        term_level_x_collection
                    where
                            collection_id = p_master_id
                        and term_level in ( 'CMQ', 'SMQ' )
                        and tr.collection_revision = gom_current_prec_revision(tr.collection_id)
                )
        )
    group by
        code,
        name
    having
        count(code) > 1;

    l_rec varchar2(4000);
begin
    open l_pts;
    loop
        fetch l_pts into l_rec;
        exit when l_pts%notfound;
        pipe row ( l_rec );
    end loop;

    close l_pts;
    return;
exception
    when others then
        gom_write_log('ERROR: GOM_DUPLICATE_PTS - '
                      || sqlerrm
                      || ' For master_id : ' || p_master_id);
        return;
end gom_duplicate_pts;
/

