Delivery-date: Fri, 18 Dec 2026 15:46:19 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZDv-003Gnt-0q
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:46:19 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id AEFDC205A6F
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:46:14 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=wjr1KwaJ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=M5L8tOZq;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797605175; a=rsa-sha256;
	cv=pass;
	b=eI+xAq+lf+FbA4A9865/MyxLyvxUlk0q8z4tj9iyUoa5U1KIC4oqkFoZVilGqeL0XI5o+e
	QZMCm+7HNQ0nUTeEBX7anK8tBp6gjqeNB09hQE0BmeX6b5nluybFj9aGj3AZAMtBXvNlnN
	annZVfOYJugl3OvzAgaBIG/28AkLt2UNsw2BAxX+tTQAcgI5ewx87RrTZVj2FCeg218QWg
	Evt7lsj8ddvDcKfhg66mYcpMD3MEdS3usRkKxcf/PVGtHHAtbFkK2/tVnV05koi0OpZOhv
	rkAIhAsjZ43yzAO0sSaxBrj0C7N1hYnUgRsFU6CR9EeRS6f712T4emjYml7Q8g==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=wjr1KwaJ;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=M5L8tOZq;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797605175;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=g3+wkPrjrZGbySmBve/NTVVfAp0jENSdOQbDC/fdfzE=;
	b=gv6Nyo4MK6tFY/CNFURS2AqXPpgunRW7dvaXuX6FgNTm/49NxYgTbkoJYje1VnLkzJvvQp
	Gs7hHwND8jG2zW9Rs9tDUpL/0t2U3HpsJYHRskTM2ugCh1uHs9ILn/LLBPZqTW3DqCNqpC
	vsjyh2hWaVPZCusKZm87mKfd7pnL8U42WreLKuXkkD26coMkqajaLtDsnK2il33ljEikmT
	qNUM3BUMIdimLOlwap3CBzvXtDLR/pAnv7X4bQxl4nxGV9vijxJfiK1GreNSd3DteS2NDv
	/B++5uvq0N09byEvpRbPQmSpXgnPHzVRJCxXfvzVlngSpv/pndLjRDC8ZaNbnA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g3+wkPrjrZGbySmBve/NTVVfAp0jENSdOQbDC/fdfzE=; b=wjr1KwaJk52Dw+
	bMRRkp+2G62Sj7W7E7dfhJILBsnJzUtLnorJ65xE/AT6OeNrAtkLiPyoVDoLa7kNcIHTFpDQnxW6s
	lWpRWk9r8cnHp4fJXfkjtSTpd28wEmxlpwQfH1ZK+HWaS2a/Hlo2jamvwM2P/oqHAdz3800u0VubS
	xdpLPnQ/zVBIoEtsPdtqHDybH6gpfKRjPj+SCSGDGX1Z+jJWlzf77Dvs67DDN/evpWFFjH7GruiA5
	/W0jwSS90+PlPMAJTBqWB3EIPqNYPpiFqPjgWUOH1t78sUtZi1M7aHx6wUfP2IVOcUA65VQhuGtrs
	8tRHzdfZVMelK6+ETFwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZDA-00000002oS6-357s;
	Fri, 18 Dec 2026 14:45:32 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZD7-00000002oRX-0L5J
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:45:31 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5D766205A6F;
	Fri, 18 Dec 2026 15:45:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797605126;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g3+wkPrjrZGbySmBve/NTVVfAp0jENSdOQbDC/fdfzE=;
	b=M5L8tOZq5O89JVoGkcS3s5lpptBkKsTaAy05g3GMgXxCppqI7uXLdcy8WCAgUeoI9KiD7S
	n+ptpWwxxeCfEZsd16moMR5FiN3wvCLmXXKXqLsrfhRyRq9ZHxRZQBroEMbF76ln0ewi/f
	tgqqYxXEuWdopGF1cmZ2/1hAjIlxvUJA0L4y0MJdWD+2FsgV8Xz6Q+oSo8fkQ0dAEZYasz
	CZ0+vc23B4L9ZvgCGCfBDmNyIVnKWow6GizB2s6tliwlz3C5bFVKO7QrPAJDzFmC5ioEbT
	kTCa6J4Lrxio7yRXPrF0LXI+X4KFc0pcnKTwsSu7ip2zNrhkR0baHcPfHWISAQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797605126; a=rsa-sha256;
	cv=none;
	b=edEgHSLPHNNq+ePX5dfqenytQLa2yv2SX7IFZeLgEBJ1JK9hSQeSknznCmpTwpIenHlCtJ
	7J2M1pWmjyBcen4IkuMXbphGsuSpAQssn8TJmKO+D18kmIIjTcwalxJ0INOQAEOBFfWEOK
	0/q8qUnChznjvdJ5A45PlrhctKTFuJZCviqm1phjvnEe5hLzgPW2QqN5I88FnfpWwYlqjO
	9gAJxZ3QmAm2/Brkm2QvPhghCNgaLY4CBhqiXeMdVbU2idXrx1ucEbwmWzt3NX6reHbyhk
	vB2JoDpvsIdULC31MLSg6PygV2kyYic8VdJhLpsmtBbTU6tjcg3RqI/tIuB5+w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797605126;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g3+wkPrjrZGbySmBve/NTVVfAp0jENSdOQbDC/fdfzE=;
	b=DrvhqrdDC9zBjHqYvm8PBe4kSf1a5QYUXWHPDRXyLwnqRXN3o6QGHWKb79demjkfmFHGlk
	615Lp5/6dN/+FX1SImZ5l8J4GCmKKgs+DilmhCHhHzLaLpCw/wRKDakuYTqE0naDfrZXyE
	Cs1exUSYzLAD2PVSv/lZx7OzUQw6AytFlZmsTQ1m7qDYF4th8XwxUpEJUQcPdhcmEnuJ/8
	x4xxb5eXT0TN6CFKH1Eu0v7zY2LSDkwGvcJUk4x4W3jAxl7+JSdaPW/k4evXiFrURfrMkc
	r1KWDwxNIMDixU8zP+8YjiSeBZHoWyjJ94M+g/hsO5FGUv3sLD7O6TvWLrqGVg==
Message-ID: <bc565ff7-40e8-417c-9e1a-6073e6287b1a@pengutronix.de>
Date: Fri, 18 Dec 2026 15:45:25 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/13] MIPS: stop suppressing format warnings
To: Alexander Shiyan <eagle.alexander923@gmail.com>,
 barebox@lists.infradead.org
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
 <20261218143820.2840195-14-eagle.alexander923@gmail.com>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261218143820.2840195-14-eagle.alexander923@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_064529_607362_BEBE5F41 
X-CRM114-Status: GOOD (  18.78  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Alexander, On 12/18/26 3:38 PM, Alexander Shiyan wrote:
    > arch/mips/Makefile disables -Wformat together with -Wuninitialized and
   > -Wmain. The suppression does not work with clang: -Wall is given before
   > -Wno-f [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: AEFDC205A6F
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:900:1d::77:received];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWO(0.00)[2];
	FORGED_RECIPIENTS(0.00)[m:eagle.alexander923@gmail.com,m:barebox@lists.infradead.org,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
	TO_DN_SOME(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FREEMAIL_TO(0.00)[gmail.com,lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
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
X-Stat-Signature: 9kw6f59okrpoc3g915uetra9e8tj3fk6

Hello Alexander,

On 12/18/26 3:38 PM, Alexander Shiyan wrote:
> arch/mips/Makefile disables -Wformat together with -Wuninitialized and
> -Wmain. The suppression does not work with clang: -Wall is given before
> -Wno-format and GCC honours that order, but clang re-enables -Wformat
> whenever -Wall appears anywhere on the command line, so LLVM=1 builds
> still report the warnings while CROSS_COMPILE builds stay silent.
> 
> There is no reason to hide them in the first place. Drop -Wno-format and
> fix the only mismatch it was covering: do_bootm_elf() printed a u64 entry
> point with a 32-bit format.

Where is this do_bootm_elf() fix it speaks of?

> The whole defconfig matrix builds without format warnings for both GCC
> and clang after this change.

defconfig matrix meaning that the CI defconfig workflow succeeded?

Cheers,
Ahmad

> 
> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
> ---
>  arch/mips/Makefile | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/mips/Makefile b/arch/mips/Makefile
> index 8569bcbabe..869e000d3a 100644
> --- a/arch/mips/Makefile
> +++ b/arch/mips/Makefile
> @@ -25,7 +25,7 @@ KBUILD_CPPFLAGS += -D__MIPS__ -fno-strict-aliasing $(call cc-option,-fno-merge-c
>  
>  cflags-y += -G 0 -mno-abicalls -fno-pic -pipe
>  cflags-y += -Wall -Wstrict-prototypes \
> -	-Wno-uninitialized -Wno-format -Wno-main
> +	-Wno-uninitialized -Wno-main
>  
>  ifdef CONFIG_32BIT
>  ld-emul		= $(32bit-emul)

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



