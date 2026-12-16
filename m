Delivery-date: Wed, 16 Dec 2026 11:01:10 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdlos-002WLo-2q
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 11:01:10 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 4B44C205A67
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 11:01:10 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="pmY8/jTW";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Q1xFUiFN;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797415270;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=wK6ZQYfH6vrH213FDoRKxJE1W9JhRf6R4M4lPo47el0=;
	b=L3MkMDTtvuHiGGvcybA5uh/zN35jJNGarX1w1Xtj23x8N8+rI9q71rJPz8wTmt3EfXZZ1q
	tkDtwL1f39s3MjJ985QvXxiSIW9ePiTeivpe0UWf2dy+B32dvN6AMHxbma8IKACc9xfiwc
	qToV9d6FQKc1ZG7J9TLtRzYQ6x8pCm1vWUgX40L6O/Pb4HMlvxQR4VOyUXfPUzt8K7+pEC
	5hqCtkQ1Vu35FDQnwBVYG+goYUkFOJCnvhuJcI5AOtHYvUUPubSi/N0X+0DmnRFYo7t5e6
	xHHbErkjSdE0+HrGCpOAh3wk7TYR/FwBGrCkv2pWkS/w9nE5bH0feFxkrSCzCQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="pmY8/jTW";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Q1xFUiFN;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797415270; a=rsa-sha256;
	cv=pass;
	b=boZj5so0UimOW0yEcthTMusb/10zM8C2lMNXtxpQ+Ue2nldY8p4VA8zee1qZUptvb3Srrj
	wgnjbxId/h9RRAUhSIad9H7+10hFSukS0g3RZlOR411sYfEQCuEiMxEJBvnyU/iib9d0ME
	USeA9Pu6D2mYAMSyVcbv8HjF3zHKpNGds1gxymVA64/WvVIZxQVTTBv2nyBDF2yNZtMCkc
	gVTNI28ApQHt30gy89ZK3tzAv5M1D3o5PIQzj65YXRAGse5OSWtHkV67RQDHsIQ6Pp34at
	puPojAihkWaZz6ECvussK70WscdXnZ5ekxep7sEAzsBBQfrcCNz4NdsokwBUVg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wK6ZQYfH6vrH213FDoRKxJE1W9JhRf6R4M4lPo47el0=; b=pmY8/jTW7Rjw6m
	LAAbgjdHZlrj8j6rmk20DczxdzcWGGwuBjZVFq5CrEtpx+V2OALw8okGK1LRdZttUcme05B1CvYOe
	QK9BsNzCcUdxkj7PGmRKIWAtFyvPFzTW4L8l6HGcNjAMpuUIjoa4+aEXZUgKPE1WY9SZaffb2NLk9
	SBbbiY7Jx0Qy7fkcOtHE7xdIuel7fUnT5QB6m72aDPP0gPkPGjZazSdJgubMjkawQZmgW94KWEPLu
	c/a6rQhXuz7l4eSe7NgeBROMojmdaz9itCVvOOpz8XeM6KkL+r7YP9MujBk1eBoMgl1QpHV5+ZBQd
	GJ507jsOf9DdHkgkyZ+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlO7-0000000DA06-0c40;
	Wed, 16 Dec 2026 09:33:31 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlO4-0000000D9z3-1iA8
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:33:30 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8D65D200F7A;
	Wed, 16 Dec 2026 10:33:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797413606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wK6ZQYfH6vrH213FDoRKxJE1W9JhRf6R4M4lPo47el0=;
	b=Q1xFUiFNdXMaNTw3Qm3eM6/bdZ4t7qtyZ2un8wVhHwWLRqN5X+/2s8QoMysgEzNATOmlCx
	f2YCA8uSD2GkNeUM0yWLXi9ZtPWOuXN7TDRwQpstGYEfgEnS5vSvHzCrfTXAAE+9eo6nAf
	mSEbd7YX5tqn7gVGls+tTf8uOB4ZGx6WWXAv3N7uFZVL6TDXkuF9/aZz0nTQPVWrlk1yQe
	WDs0U5z/REM7OGfXYgiLpmR4hKa3qbtkZqHVFo6v+Ei1eAx8s+VL+HMGejrlRI9XNs/OaJ
	1bhKFpfwD2BytAtgHvek0UUuajcN44UpZcePcSaqKXa2hsSN9ZkAhXmDiIFMow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797413606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wK6ZQYfH6vrH213FDoRKxJE1W9JhRf6R4M4lPo47el0=;
	b=MmTuuzoWAeuk08oIgywy8Oxa1iPtau/EbTWjDhkyqkE5gl4oidVspBLey7hBAQaRZwKXWv
	EE/JJ2a5zGwWe1M6iJqd5tzUlTj5ypzDICsjSKyCNBJQgmO4l+h89iZieBkknJoxdHMBme
	udD7Kq73HE1X0rNz7NhSKqctJEp0cFFTHW/QqUXiBh8NGFinshknZ2dKfGKBr0iILJpcbQ
	nQQZMPdJnCPsD1s++cl7AhKbYT1rvd+MTIkvl+hYxWC/VY/l/l/WR3EAicrTIA1Zht4egQ
	0CAg/ZwFTcLrGqIY9txSFbQkCYSD0vhzTv9Cz8YnJZYfDvolk1iU8ZXPTsGJ4w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797413606; a=rsa-sha256;
	cv=none;
	b=WAuODgIMkoMTzxaiLsAkEch+ejEzdeV+0tfXtEx6eAF8uDnh+jjv9U1x/oAkws01nGxBmb
	JXmVK1th8ynI9lptyZSSBhF/Rzgyy0NQQzV16Pm6LdYUoD3tTEgMwK+ZsrLxNr2qxwcsIk
	F5i7CSiOkg3QluiVIjCMDHXCyy+s/ndQuoDhs4uIl2AYUEbX93brEt51ToAAi9CZt2CY6l
	ZMAwpTj+QGDgFRbG1Nrpioy/2yFzt7X8NWbClQYLzao4R68axRplmxu1izZPuIMzExGwbS
	cRI8LD5NcehHUC0hJR7A57JIqNXAEZEPPzlxvIxcN0oQ6hxG/tIOiiBXZ1hLAw==
Message-ID: <a8e44a23-cf74-44b2-96eb-bdd065811c6c@pengutronix.de>
Date: Wed, 16 Dec 2026 10:33:26 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] tee: optee: sort Kconfig and Makefile entries
To: Alexander Shiyan <eagle.alexander923@gmail.com>
Cc: barebox@lists.infradead.org
References: <20261216091318.3844392-1-eagle.alexander923@gmail.com>
 <20261216091318.3844392-3-eagle.alexander923@gmail.com>
 <eda501b8-83ad-4205-94d6-df5c63c9426a@pengutronix.de>
 <CAP1tNvS9HbeYsW9+MMbcNapeT3Aa5tH3VFLcvqeTo65gBQ-Jzw@mail.gmail.com>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <CAP1tNvS9HbeYsW9+MMbcNapeT3Aa5tH3VFLcvqeTo65gBQ-Jzw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013328_596118_38991EF7 
X-CRM114-Status: GOOD (  16.95  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Alexander, On 12/16/26 10:26 AM, Alexander Shiyan wrote:
    > Hi Ahmad, > > ... >> On 12/16/26 10:13 AM, Alexander Shiyan wrote: >>>
   OPTEE_DEVFS was placed before OPTEE_AVB_PERSISTENT_VALUES although the >>>
    symbol [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Rspamd-Queue-Id: 4B44C205A67
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:900:1d::77:received,2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWO(0.00)[2];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	FORGED_RECIPIENTS(0.00)[m:eagle.alexander923@gmail.com,m:barebox@lists.infradead.org,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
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
X-Stat-Signature: jt9o6ieiyf8mrzwibgwf6tnm76id6d9n

Hello Alexander,

On 12/16/26 10:26 AM, Alexander Shiyan wrote:
> Hi Ahmad,
> 
> ...
>> On 12/16/26 10:13 AM, Alexander Shiyan wrote:
>>> OPTEE_DEVFS was placed before OPTEE_AVB_PERSISTENT_VALUES although the
>>> symbols are otherwise alphabetical. Move it to the right place and sort
>>> the Makefile entries as well.
>>>
>>> No functional change.
>>>
>>> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
>>>> Is this worth the downside of making git blame less convenient?
> 
> Fair - sorting for its own sake is not worth it. For the Makefile part it
> does more than reorder: "obj-$(CONFIG_OF_FIXUP_OPTEE)" was the first line
> while of_fixup.o is a helper of the OPTEE object set, so it moved next to
> the other obj-$(CONFIG_OPTEE*) entries, which is where you'd look for it.
> The Kconfig part is pure sorting of two symbols.
> 
> I'm fine dropping this patch entirely if you'd rather not have it. The
> rest of the series does not depend on it - tell me and I'll send v2 with
> three patches.

obj-$(CONFIG_OF_FIXUP_OPTEE) as first entry indeed looks out of place.
Give that the change is minimal:

Reviewed-by: Ahmad Fatoum <a.fatoum@pengutronix.de>

But in general, I think alphabetic sorting on its own is not enough of
an argument to move things around.

Thanks,
Ahmad

> 
> Thanks!

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



