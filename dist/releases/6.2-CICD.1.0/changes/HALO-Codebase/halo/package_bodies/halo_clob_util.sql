-- liquibase formatted sql
-- changeset HALO:1764246180820 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\halo_clob_util.sql
-- sqlcl_snapshot src/database/halo/package_bodies/halo_clob_util.sql:null:5855691377dbdc8528ce81af6bb9e8e033cd91d8:create

create or replace package body halo.halo_clob_util as
/******************************************************************************
   NAME:       HALO_CLOB_UTIL
   PURPOSE:    Package provides clob string handling utilities that are not 
			   part of DBMS_CLOB

   REVISIONS:
   Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
   1.0   2024/05/18  CA   	  Initial package procedures / utility
                                 - REGEXP_SUBSTR_CLOB   CLOB equivalent function to regexp_substr   for string operation
                                 - TRIM_CLOB            CLOB equivalent function to trim - however at the moment only for trainling characters implemented.

******************************************************************************/

/*******************************************************************************************************************************
 Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
   1.0   2024/05/18  CA   	  CLOB equivalent function to regexp_substr for string operation.
                              Function splits the clob in varchar2(32767) chunk sizes and applies
                              to it regexp_substr
            Input Parameters:
                p_clob:            Input clob text to inspect.
                p_pat:             The regular expression pattern to search for      
                p_start_pos:       optional - The start position in p_clob where the search starts.  Default is 1
                p_occurance:       optional - Speifies which occurrence of the pattern to match.  Default is 1
                p_match_parameter: optional - A text literal that lets you change the default matching behaviour of the function.
                                    Accceptable values:   'i': Case-insensitive matching.
                                                          'c': Case-sensitive matching
                                                          'n': The dot(.) matches new lines
                                                          'm': Treats the source string as multiple lines
***********************************************************************************************************************************/
    function regexp_substr_clob (
        p_clob            in clob,
        p_pat             in varchar2,
        p_start_pos       in integer default 1,
        p_occurance       in integer default 1,
        p_match_parameter in varchar2 default null
    ) return varchar2 is

        l_offset      integer := 1;
        l_shift_char  number := 200;
        l_chunk_size  integer := 32767;   -- pl*sql max varchar2 size.
        l_chunk       varchar2(32767);
        l_ret_str     varchar2(32767) := null;
        l_str_pos     integer := p_start_pos;
        l_chunk_occur integer := p_occurance;
        l_next_occur  integer := 1;
        l_found_occur integer := 0;
        l_stop_loop   boolean := false;
    begin
	-- Loop through CLOB in smaller fixed sized pieces
        l_chunk := dbms_lob.substr(p_clob, l_chunk_size, l_offset);
        l_ret_str := regexp_substr(l_chunk, p_pat, l_str_pos, l_chunk_occur, p_match_parameter);
        if l_ret_str is not null then    -- criteria was met within first sting junk.
      --   GOM_WRITE_LOG('REGEXP_SUBSTR_CLOB: Retrun Value 0:  ' || l_ret_str || ', Occurance:  ' || l_found_occur || ' ' ||  p_occurance || ',  ' || l_chunk_occur );
            l_stop_loop := true;
        end if;
        while
            ( l_chunk is not null )
            and ( not l_stop_loop )
        loop			
		-- search for pattern in current varchar2 piece
            l_ret_str := regexp_substr(l_chunk, p_pat, l_str_pos, l_next_occur, p_match_parameter);

		-- Increment occurance in case previous search returned a match.
            if l_ret_str is not null then
                l_found_occur := l_found_occur + 1;
                if ( l_found_occur = p_occurance ) then
                    l_stop_loop := true;
                else
                 -- Reset variables for next string junk
                    l_ret_str := null;
                    l_next_occur := l_next_occur + 1;
                end if;

            else
            -- Reset variables for next string junk
                l_offset := l_offset + l_chunk_size;
                l_next_occur := 1;
                l_str_pos := 1;
                l_chunk := dbms_lob.substr(p_clob, l_chunk_size, l_offset);
            end if;

        end loop;

        return l_ret_str;
    end regexp_substr_clob;	

/*******************************************************************************************************************************
 Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
   1.0   2024/05/18  CA   	  CLOB equivalent function to trim - however at the moment only for trainling characters implemented

            Input Parameters:
                p_action:           Optional - Describes the action the function is to perform.  Default = 'TRAILING'
                                       'TRAILING'   Removes characters from the end of the string  - currently only this 
                                                    options is implement.  Other standard options to implement are 'LEADING'
                                                    and 'BOTH'
                p_trim_char:        The character to remove. 
                p_clob:             The CLOB text from which to remove characters     

***********************************************************************************************************************************/
    function trim_clob (
        p_action    in varchar2 default 'TRAILING',
        p_trim_char in varchar2,
        p_clob      in clob
    ) return clob is
        l_clob     clob;
        l_clob_len number;
        l_split    number := 0;
    begin
        dbms_lob.createtemporary(l_clob, false);
        l_clob := p_clob;
        l_clob_len := dbms_lob.getlength(p_clob);
        case
            when upper(p_action) = 'TRAILING' then
                for i in reverse 1..l_clob_len loop
                    if dbms_lob.substr(p_clob, 1, i) != p_trim_char then
                        l_split := i;
                        exit;
                    end if;
                end loop;

                if l_split > 0 then
                    l_clob := dbms_lob.substr(p_clob, l_split, 1);
                end if;

        end case;

        return l_clob;
    end trim_clob;

end halo_clob_util;
/

