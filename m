Delivery-date: Tue, 01 Dec 2026 11:17:44 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYKvg-005BMa-2O
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 11:17:44 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 06F5220200B
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 11:17:44 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=dWhJWgad;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=hJ9Q6YqK;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796120264;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=poF4MPANJNBB4Ifd8/XDFZruMvkmmAIslMAlUoeAO9I=;
	b=Sj2/i+W5OCwlMYZjLkKY/z9PAayh8V3+8VHtTf3ILpaDrEL+JvmKhU+qpuMC3uiU3cjEC/
	nab0uIEkbYH8GvHZtDrS4EhZ37j/2EuoGyOT2zfwLRpCClqp4uVfLFcDD+zcN0q2t61wWT
	vSBpi2PmEwv7vLNB9cmfJ1wskaOhQL51zpdfxuntU8wcD0JTH0LzQ1nLgOpnhi3oT2sloe
	vqC9+5DrLZ9u21gDxWEX3NT1zqrNsnfua50c24xg6Sm6mr5A7W39qL6CCakrAJoGKGTZQQ
	QFuUhtWIEVemSsbR9PzH5DlayWtKR4WljZagF/ac4iX7d5t2p2PVnm7v82MDGA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=dWhJWgad;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=hJ9Q6YqK;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796120264; a=rsa-sha256;
	cv=pass;
	b=G8+aFqe9aE/SnvT0ORfvoNXUTz35Xz9LDn8inpoCE10hYRhc9aBIwkCy+7ea4/bS7M0lx+
	LmXEHjna0kcczaKl8ce/t+jqe0moak1idE4k3nyuPqJFBXnT0BEX1i/YrVgKFDOjkczQ/h
	OsKk5Mv9H47y+mICKkbcQ0T2fzj9cyAktlDA7b/oedJisnHTuMrs3wR1kXZBXkXoez7gdp
	sWQYA6LvIOYFWq1ZB08tdKkeXUZ1h+XrupedRyfd/pG5On0qQmkgsNy46EhsRfMQKQlNKW
	XnSS/yv0ohp/majFQZugdSd+TIMucbS4F9uqvH/MP9XoOUoPYdvPPnRxWpGQCw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=poF4MPANJNBB4Ifd8/XDFZruMvkmmAIslMAlUoeAO9I=; b=dWhJWgadgjH3VE
	tHubi4zXe/gDIwxBEN/fVEepMvgiyXNw/yK61l8vrk84S19L5lE8Vpu8Yx9qHEF/7DWq+Av3qqMlx
	nrKjA/7H+XX/giM2y8L1/5BTskF7zW+0x044thsnd1YJs1zcapbKP0Xmrkg3rKPFyWhFaMMWnHqqu
	wg2pE2sPufLg/NtlylkuxwOYAQfF6kb/XCa7TLJYjpI/7ldj8da5/RUXA4Q/+3ane5ZX54JiY2Do5
	KtOVdjosU2nwGaKcEN58lYE3cCK27VTyQZkVS9lLhakWKHeTFxJc1Pg65TRTwRbwjS/Xw1a1+EoUL
	067BptOF53glBwOGBhWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKFx-00000007D7w-2GtG;
	Tue, 01 Dec 2026 09:34:37 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKFu-00000007D6F-0AWm
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 09:34:36 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B355A201BD1;
	Tue, 01 Dec 2026 10:34:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796117670;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=poF4MPANJNBB4Ifd8/XDFZruMvkmmAIslMAlUoeAO9I=;
	b=hJ9Q6YqKFP4L+KWPlq1dUoanIElDrx2kwm4q3sB8qFCaoB+pMrEXteNrNeNV4SXtbPA3k9
	7YE+yRAm0StMvHsjN2c8nd8pyBSVIAvpJm3Q1gt3mvjvxIyLK9cvIZo/04rsIWUM5gGaP2
	1ymrooKSz5Y5EMTcPlWI8YH+n/jotK941t1Y6p7NS6zqX3VZqKPfdnO095piSLfEO4UK90
	WgH2uny/ZD4Kxni3Njt3v7ToEGNdhInDK10LZdqqWMhjqrqg7SB++TuA99FBwsVy+Ev25w
	l0+ztPVSKvm0+m6JlMit8TYVSlwsJMKdi6tjp8zvJ+YH9kxBHsn9tXIeF9q9qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796117670;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=poF4MPANJNBB4Ifd8/XDFZruMvkmmAIslMAlUoeAO9I=;
	b=Xreaf3PtJ+1frT3ZU066QEY8hQ5m5ed+8Rb6ypxUI1rKHSYmkVcQ458Gu3qJzwbpFLH9Oq
	BSFwOGGeHjjyDqm5DBAyYMhq1sNulI9gUGWEs/MTvWMRkUcrA5rCQZU7ryhH2lgy1Nfx/o
	SgVgD5sV2J8h0cVBWAO+QQAYwu7D65cNSlrx06lUtX3eWf+lwSsf117sDJha/YeorwFnoy
	cbtCXz9jxRyTfanUB469DadkddDtIE/mlfyj+YdJbg+JTfCrHsgiE3PMZ8CABjld+mW+l2
	z95/ljmntgFIbz1kuMmZoWc5GeJPhhSVwsCM5bpkLtnJbeeO56eifI+pKHPtTA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796117670; a=rsa-sha256;
	cv=none;
	b=UJwsG445A+E8bjYI8wyjLu5EbEY3rAGH1IyP+o5/taSOTJ54frQ/Lasxj6V608Y6u3HAG8
	ylo6pG6bVSFIIpGBnjcc0k4vZl5KxgxXikNOYjXVOv2T52cXHjExZSxbtjypGaQBt1zssQ
	cXQ9+vm8dhtuNUTO14Tm4ch/k9F/q07/9rAoLMd0m3vUEO3WFVmFaAigoJSpw6PhlM5XOG
	jLaQG9/owWSjR+1uk8yCIEJxJxU2MgCkxn8F4OhWa3SS/TvsQit8tw1hnNVjLBafRCbvjA
	tkesEXZman+4NbhPxnqTsYEl/4bRw5Dp0RDQOen8gx4S8wYfpYTIFLh+EOZjYw==
Message-ID: <d13a3481-6c5e-467c-a522-c2d70ef62781@pengutronix.de>
Date: Tue, 1 Dec 2026 10:34:30 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] ARM: nxp-imx93-frdm: adapt the 2CS DDR timings for
 barebox
To: Freimut Diener <f.diener@pengutronix.de>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 "open list:BAREBOX" <barebox@lists.infradead.org>
References: <20261127-imx93-frdm-2cs-ddr-v1-0-64f5a99b3e4b@pengutronix.de>
 <20261127-imx93-frdm-2cs-ddr-v1-3-64f5a99b3e4b@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261127-imx93-frdm-2cs-ddr-v1-3-64f5a99b3e4b@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_013434_244288_12CFACC5 
X-CRM114-Status: GOOD (  21.20  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi, On 11/27/26 10:42 AM, Freimut Diener wrote: > Use the
   barebox i.MX9 DDR header and give the imported timing data a > board-specific
    symbol so the FRDM board code can select it separately > from the ex [...]
    
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Stat-Signature: 4qk5kt5dsnishyuqzkmgtf99rnh9gr4k
X-Spamd-Result: default: False [-60.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:900:1d::77:received,2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	DMARC_NA(0.00)[pengutronix.de];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TO_DN_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 06F5220200B

Hi,

On 11/27/26 10:42 AM, Freimut Diener wrote:
> Use the barebox i.MX9 DDR header and give the imported timing data a
> board-specific symbol so the FRDM board code can select it separately
> from the existing 1CS timings.
> 
> Follow the 1CS configuration by training only at 3733 MT/s, with both
> 1D and 2D training. Drop the 1866 and 625 MT/s training messages and
> remove those rates from the advertised frequency table so it only
> lists the operating point that was trained.

But why? Did it break anything to have these extra training points?

Cheers,
Ahmad


> 
> Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
> ---
>  .../boards/nxp-imx93-frdm/lpddr4x_2cs_2gb_timing.c | 96 ++--------------------
>  1 file changed, 5 insertions(+), 91 deletions(-)
> 
> diff --git a/arch/arm/boards/nxp-imx93-frdm/lpddr4x_2cs_2gb_timing.c b/arch/arm/boards/nxp-imx93-frdm/lpddr4x_2cs_2gb_timing.c
> index 6dfa637a1c..4aaadf5bcc 100644
> --- a/arch/arm/boards/nxp-imx93-frdm/lpddr4x_2cs_2gb_timing.c
> +++ b/arch/arm/boards/nxp-imx93-frdm/lpddr4x_2cs_2gb_timing.c
> @@ -8,8 +8,10 @@
>   * Align with uboot version:
>   * imx_v2022 and above version
>   */
> +
>  #include <linux/kernel.h>
> -#include <asm/arch/ddr.h>
> +#include <common.h>
> +#include <soc/imx9/ddr.h>
>  
>  static struct dram_cfg_param ddr_ddrc_cfg[] = {
>  	/** Initialize DDRC registers **/
> @@ -1280,80 +1282,6 @@ static struct dram_cfg_param ddr_fsp0_cfg[] = {
>  	{ 0xd0000, 0x1},
>  };
>  
> -static struct dram_cfg_param ddr_fsp1_cfg[] = {
> -	{ 0xd0000, 0x0},
> -	{ 0x54002, 0x1},
> -	{ 0x54003, 0x74a},
> -	{ 0x54004, 0x4},
> -	{ 0x54006, 0x15},
> -	{ 0x54008, 0x121f},
> -	{ 0x54009, 0xc8},
> -	{ 0x5400b, 0x4},
> -	{ 0x5400d, 0x100},
> -	{ 0x5400f, 0x100},
> -	{ 0x54012, 0x310},
> -	{ 0x54019, 0x1bb4},
> -	{ 0x5401a, 0x32},
> -	{ 0x5401b, 0x1126},
> -	{ 0x5401c, 0x1108},
> -	{ 0x5401e, 0x4},
> -	{ 0x5401f, 0x1bb4},
> -	{ 0x54020, 0x32},
> -	{ 0x54021, 0x1126},
> -	{ 0x54022, 0x1108},
> -	{ 0x54024, 0x4},
> -	{ 0x54032, 0xb400},
> -	{ 0x54033, 0x321b},
> -	{ 0x54034, 0x2600},
> -	{ 0x54035, 0x811},
> -	{ 0x54036, 0x11},
> -	{ 0x54037, 0x400},
> -	{ 0x54038, 0xb400},
> -	{ 0x54039, 0x321b},
> -	{ 0x5403a, 0x2600},
> -	{ 0x5403b, 0x811},
> -	{ 0x5403c, 0x11},
> -	{ 0x5403d, 0x400},
> -	{ 0xd0000, 0x1},
> -};
> -
> -static struct dram_cfg_param ddr_fsp2_cfg[] = {
> -	{ 0xd0000, 0x0},
> -	{ 0x54002, 0x102},
> -	{ 0x54003, 0x270},
> -	{ 0x54004, 0x4},
> -	{ 0x54006, 0x15},
> -	{ 0x54008, 0x121f},
> -	{ 0x54009, 0xc8},
> -	{ 0x5400b, 0x4},
> -	{ 0x5400d, 0x100},
> -	{ 0x5400f, 0x100},
> -	{ 0x54012, 0x310},
> -	{ 0x54019, 0x994},
> -	{ 0x5401a, 0x32},
> -	{ 0x5401b, 0x1126},
> -	{ 0x5401c, 0x1100},
> -	{ 0x5401e, 0x4},
> -	{ 0x5401f, 0x994},
> -	{ 0x54020, 0x32},
> -	{ 0x54021, 0x1126},
> -	{ 0x54022, 0x1100},
> -	{ 0x54024, 0x4},
> -	{ 0x54032, 0x9400},
> -	{ 0x54033, 0x3209},
> -	{ 0x54034, 0x2600},
> -	{ 0x54035, 0x11},
> -	{ 0x54036, 0x11},
> -	{ 0x54037, 0x400},
> -	{ 0x54038, 0x9400},
> -	{ 0x54039, 0x3209},
> -	{ 0x5403a, 0x2600},
> -	{ 0x5403b, 0x11},
> -	{ 0x5403c, 0x11},
> -	{ 0x5403d, 0x400},
> -	{ 0xd0000, 0x1},
> -};
> -
>  static struct dram_cfg_param ddr_fsp0_2d_cfg[] = {
>  	{ 0xd0000, 0x0},
>  	{ 0x54003, 0xe94},
> @@ -1967,20 +1895,6 @@ static struct dram_fsp_msg ddr_dram_fsp_msg[] = {
>  		.fsp_cfg = ddr_fsp0_cfg,
>  		.fsp_cfg_num = ARRAY_SIZE(ddr_fsp0_cfg),
>  	},
> -	{
> -		/* P1 1866mts 1D */
> -		.drate = 1866,
> -		.fw_type = FW_1D_IMAGE,
> -		.fsp_cfg = ddr_fsp1_cfg,
> -		.fsp_cfg_num = ARRAY_SIZE(ddr_fsp1_cfg),
> -	},
> -	{
> -		/* P2 625mts 1D */
> -		.drate = 625,
> -		.fw_type = FW_1D_IMAGE,
> -		.fsp_cfg = ddr_fsp2_cfg,
> -		.fsp_cfg_num = ARRAY_SIZE(ddr_fsp2_cfg),
> -	},
>  	{
>  		/* P0 3733mts 2D */
>  		.drate = 3733,
> @@ -1991,7 +1905,7 @@ static struct dram_fsp_msg ddr_dram_fsp_msg[] = {
>  };
>  
>  /* ddr timing config params */
> -struct dram_timing_info dram_timing_2CS_2GB = {
> +struct dram_timing_info frdm_imx93_dram_timing_2cs = {
>  	.ddrc_cfg = ddr_ddrc_cfg,
>  	.ddrc_cfg_num = ARRAY_SIZE(ddr_ddrc_cfg),
>  	.ddrphy_cfg = ddr_ddrphy_cfg,
> @@ -2002,7 +1916,7 @@ struct dram_timing_info dram_timing_2CS_2GB = {
>  	.ddrphy_trained_csr_num = ARRAY_SIZE(ddr_ddrphy_trained_csr),
>  	.ddrphy_pie = ddr_phy_pie,
>  	.ddrphy_pie_num = ARRAY_SIZE(ddr_phy_pie),
> -	.fsp_table = { 3733, 1866, 625, },
> +	.fsp_table = { 3733, },
>  	.fsp_cfg = ddr_dram_fsp_cfg,
>  	.fsp_cfg_num = ARRAY_SIZE(ddr_dram_fsp_cfg),
>  };
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



