create or replace function halo.gom_split_clob (
    p_str       clob,
    p_split_pos number,
    p_firstlast number
) return clob as
    l_length     number := 0;
    l_lob_length number := 0;
    l_clob       clob;
    l_subc       clob;
----------------------------------  
-- Parameters:
-- p_str: Input string
-- p_split_pos: Where to split
-- p_firstLast: 1 = first part, 2 = last part
-- V2, 29-10-2021 PSP, JIRA HAL-176 Updated to support CLOB size event- and Narrative data
-- V3, 07-05-2024 PSP, HLP-8860, HLP-8545 Updated splitting to take split character into consideration also in the 2nd part of the narrative.
----------------------------------
begin
    l_lob_length := dbms_lob.getlength(p_str);
    if l_lob_length <= p_split_pos then
        l_length := l_lob_length;
    else
        l_length := dbms_lob.instr(p_str, ' ', p_split_pos);
    end if;

    if l_length = 0 then
        return p_str;
    else
        if p_firstlast = 1 then
            return dbms_lob.substr(p_str, l_length, 1);
        else
            for i in 0..20 loop
                begin
                    l_subc := l_subc
                              || dbms_lob.substr(p_str, 20000,(20000 * i) + 1 + l_length);

                exception
                    when others then
                        exit;
                end;
            end loop;

            return l_subc;
        end if;
    end if;

end;
/


-- sqlcl_snapshot {"hash":"f1256328c0e8a2490082859e68f37163a2702c2e","type":"FUNCTION","name":"GOM_SPLIT_CLOB","schemaName":"HALO","sxml":""}