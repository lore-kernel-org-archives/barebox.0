Delivery-date: Thu, 10 Dec 2026 11:34:56 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbbUG-000TsS-20
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 11:34:56 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id CD284200060
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 11:34:55 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=yjKyQ3+8;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=QEpLn6f1;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796898896;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=59tPsII0kyobpgLzJm/MK8RdhjPNJ32iWXm/2oI4mMY=;
	b=RQq/Xbu6qTWtlWQNyeKB6VRG5eTmVqUl83hH5QUPCCUhJ/8r6W+JnK3SXffj7ns8RBbxG7
	neY87AOrE+qlgPankPnTAYMgTQkOE+jeJ+NWSWFGUl7wLoRUTgRjbo9yPlLf48he17iOID
	wts10IXIBQ+llYHbH80zViAaPAAcF0ITNwc3P2YqCRL6fab7+Uy6CKPicSPGUaI3sEgU5U
	Zg8LI3lIjRPetuV/op8Ys29Fc4WAOFdkfE0nXG1FfTxb301yrbrVQBsedxpClW7gfuLXtY
	MVbNyFbOoLWxpyVAHzGieGlbctVYTtc1p63GWzZtr5r4z4YCS0z4VUM3zPgl8Q==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=yjKyQ3+8;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=QEpLn6f1;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796898896; a=rsa-sha256;
	cv=pass;
	b=BjxeHzR2dUkykUYhM3UFcvbqUnXgUo7Xi5umDqTI/JuNiYwuUtr3SW45kf07+wuXbDQOln
	GGAdBNWQMjew/AvNHOO+pgIzf9RTjQOT3WOQUB+wKofaHsRPJdPavTzM070r0OQ5di7sjx
	32NUBmpfil7oX4nQ407Hk6Fn8qItpq6TRoRNYHCGA+SNSGVC+0nsnoTes3EvY4eAg/Stsw
	qIZyYBoLS2WULoXrDOhsDs/soVt6EVj8dAws9k3gNppseOcIDB4q7WmmQ96Shn3msCyJNa
	ts35EpuhBUckU1TRJs+cS75ORA/yqqpYxhCP0VGXLN+MzHyyY3oNs2rSenrpGA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=59tPsII0kyobpgLzJm/MK8RdhjPNJ32iWXm/2oI4mMY=; b=yjKyQ3+8gapVVj
	NmftupQmzrfCnkpHPS/3A3i1WMQX948jBhabdUWTTTNd65Ilfx5IEuIw3BRzhflxEPqXmKgLmsHhE
	+4vOW+3CpQbeUolLil/KTp58+FGp81OgbhQaS82kX6iu+XX4l52mAGJ2YvxzQi9GiZ7EjR6FTOivY
	fDra37ZDawnQBptMqkF81EBB0kIkOoRYuUkuK5b+aV/gibH+ZqJUHwzzAy7mwUIp4Ahihix/TV63r
	uEjFiUnI72HxpJfq71Bw1Li8eFzQHRSrPZRuZQ7afd4jPn0qx61dleQrrJjylAbpy9vd02Fyqk0yR
	/b2n5i5MT+vQ9YZ9PIBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbHo-0000000EXjz-45Am;
	Thu, 10 Dec 2026 10:22:04 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbHm-0000000EXiv-1Zni
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 10:22:03 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 04E53205C62;
	Thu, 10 Dec 2026 11:21:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796898120;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=59tPsII0kyobpgLzJm/MK8RdhjPNJ32iWXm/2oI4mMY=;
	b=QEpLn6f1c3vWDVaiXhwpUvzhCnEE8HxfI2XQMZTFfArOtIec8pNHVFB49bb78ler9lhhth
	bWj1gbppNIGblyHyGIDFvkC4bm1GAimKrdZ9/KD+PRo9JI/Vkwo85DjUb5G4UU9jsS6qIZ
	IRZaBZy3KxTBi7ypzDQqyaFQCe1WtSFGal2S8cvU3h/+lVJH9/ZgpoQPf38xmhACDRW4Ji
	9+x0W1Kh9jPOfKnfUJaAI/UPtVORxXY4nEBm6YEbzozeskpu7Ofd6RiPSC6gIB6EZvpfxh
	hZ9Hi4JXx1QdEocFJEg/tPFvM8O4AfbBGhwWvVZK/BGRf7aet/W2Pf0lzheJLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796898120;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=59tPsII0kyobpgLzJm/MK8RdhjPNJ32iWXm/2oI4mMY=;
	b=BBvwQSRIWmwjsC6kaAMeAmWTI4Mlt9hDUXPRBtoQf1NItQw+yEN1bNIqdjUIxUL8jzhlgX
	DeGNrry3syxdhUfx/d3ldslYPn6rn2ybrFA0b2t4vC/yx8P6mLuR3jTfjx4aDSW5w4kNJb
	rDe4VO6V/FS5FmA1jOuEV8U6RRdZBg0TeHkonFDfcwoNDJm96ntoNmOAiocQCBXm56vyET
	+ed7JfKXra3GB5qMUKrpipYOsTMBj+VcglcMGYriuxAM+JlaCc3P3w4+hFdWM7oD0g1FKC
	SZfGEnoatXaUxiEdLZKm6VGwejuNVF5lBR9TSrW+sSEfAlI7ZKoXVvsm7Llj7g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796898120; a=rsa-sha256;
	cv=none;
	b=W3pweue/wJyH3H0bSr6tuzabc2KOAeTFtPf+9OaSdhtjCE9YUqgu17tqh6LEi1mr77Euqe
	gSmp+GMxvKjkwJ30miBT/pT+Wi4a7mwVpNlSMKpjcV73jCQTp/mkS4fl0YPVmldC86M1WP
	NTD1mTlT1gnlcgiZDr5HhSu8vQCeYgBMA01l45Qunw2oplAwTeAB8vbrYuID1ECash8kzv
	WD+wVoPVF7/4ED+sHS5dWRdxs1oHWb+TZvD3fm5Wqh8j/CZ9nJEektMKT3gP4iPkMQ5jQG
	tA60egsiOKVdYAilGNj5J96pb+B6vD+4OfYezm16KJBNQ/y7xUHLbe0h168d1g==
Message-ID: <746af8d3-34f4-4559-849f-fa54bc402d7d@pengutronix.de>
Date: Thu, 10 Dec 2026 11:21:59 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] env: emit the default environment into .rodata
To: Alexander Shiyan <eagle.alexander923@gmail.com>
Cc: barebox@lists.infradead.org
References: <20261209161034.3266392-1-eagle.alexander923@gmail.com>
 <b555054e-9d15-4ab1-865e-2e7b463cbb4a@pengutronix.de>
 <CAP1tNvQjHSWGE0qjuzOM6JbgErv+xm9ZBwLEYh7fCQNc8X_qqQ@mail.gmail.com>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <CAP1tNvQjHSWGE0qjuzOM6JbgErv+xm9ZBwLEYh7fCQNc8X_qqQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_022202_586488_FD040DC0 
X-CRM114-Status: GOOD (  17.74  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi, On 12/9/26 6:50 PM, Alexander Shiyan wrote: > That probably
    belongs in a separate series, as it touches the linker > scripts across all
    architectures and needs wider testing. I haven't > run into any [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 DMARC_MISSING          Missing DMARC policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Queue-Id: CD284200060
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:900:1d::77:received];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_RECIPIENTS(0.00)[m:eagle.alexander923@gmail.com,m:barebox@lists.infradead.org,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
	RCPT_COUNT_TWO(0.00)[2];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FREEMAIL_TO(0.00)[gmail.com];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_TLS_LAST(0.00)[];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 9qjzexydp6s4ku19t4s6f34rpx3u64rw

Hi,

On 12/9/26 6:50 PM, Alexander Shiyan wrote:
> That probably belongs in a separate series, as it touches the linker
> scripts across all architectures and needs wider testing. I haven't
> run into any issues with the public key sections so far, so I'd
> prefer to keep this patch focused on the environment fix.

Fair enough. Was worth a try. ;)

Cheers,
Ahmad

>> On 12/9/26 5:10 PM, Alexander Shiyan wrote:
>>> The default environment blobs are emitted by scripts/Makefile.env into
>>> sections named .bbenv.rodata.<name>.  Only arch/openrisc lists that
>>> pattern explicitly in its linker script, every other architecture relies
>>> on the bare .rodata* wildcard, which does not match it, so the blobs are
>>> placed as orphan sections and their position is up to the linker.
>>>
>>> On x86 EFI this is fatal: the orphan sections end up after _end, so the
>>> default environment sits in memory the allocator hands out, and on a
>>> 64-bit EFI build it was placed at 0xc2540 while __bss_stop was at 0x9e700.
>>>
>>> Name the sections .rodata.bbenv.<name> instead, so the common parent
>>> comes first and the regular .rodata wildcard picks them up on every
>>> architecture.  The openrisc linker script no longer needs its special
>>> case.
>>>
>>> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>

Reviewed-by: Ahmad Fatoum <a.fatoum@pengutronix.de>

>>> ---
>>> v2: Rename the sections to .rodata.bbenv.<name> and drop the openrisc
>>>     special case, as suggested by Ahmad Fatoum, instead of listing the
>>>     pattern in the x86 linker scripts as v1 did.
>>
>> Thanks!
>>
>>>
>>>     The public key sections keep their .public_keys.rodata.* name: the
>>>     wildcard *(.rodata*) in front of BAREBOX_PUBLIC_KEYS would match a
>>>     renamed .rodata.public_keys.* first, leaving __public_keys_start equal
>>>     to __public_keys_end and no compiled-in key registered at all.
>>
>> So let's move *(.rodata*) after RO_DATA_SECTION and reap the benefit?
>>
>> Cheers,
>> Ahmad
>>
>>> ---
>>>  arch/openrisc/cpu/barebox.lds.S | 1 -
>>>  scripts/Makefile.env            | 2 +-
>>>  2 files changed, 1 insertion(+), 2 deletions(-)
>>>
>>> diff --git a/arch/openrisc/cpu/barebox.lds.S b/arch/openrisc/cpu/barebox.lds.S
>>> index 3473181b02..726a9ca080 100644
>>> --- a/arch/openrisc/cpu/barebox.lds.S
>>> +++ b/arch/openrisc/cpu/barebox.lds.S
>>> @@ -50,7 +50,6 @@ SECTIONS
>>>       .rodata : {
>>>               *(.rodata);
>>>               *(.rodata.*)
>>> -             *(.bbenv.rodata.*)
>>>               RO_DATA_SECTION
>>>       } > ram
>>>
>>> diff --git a/scripts/Makefile.env b/scripts/Makefile.env
>>> index eb17900e44..e615b67a73 100644
>>> --- a/scripts/Makefile.env
>>> +++ b/scripts/Makefile.env
>>> @@ -16,7 +16,7 @@ cmd_env_S =                                                 \
>>>  (                                                            \
>>>       echo '\#include <asm/barebox.lds.h>';                   \
>>>       echo '.section .note.GNU-stack,"",%progbits';           \
>>> -     echo '.section .bbenv.rodata.$(subst -,_,$(*F)),"a"';   \
>>> +     echo '.section .rodata.bbenv.$(subst -,_,$(*F)),"a"';   \
>>>       echo '.balign STRUCT_ALIGNMENT';                        \
>>>       echo '.global __bbenv_$(subst -,_,$(*F))_start';        \
>>>       echo '__bbenv_$(subst -,_,$(*F))_start:';               \
>>
>> --
>> Pengutronix e.K.                  |                             |
>> Steuerwalder Str. 21              | http://www.pengutronix.de/  |
>> 31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
>> Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |
>>
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



