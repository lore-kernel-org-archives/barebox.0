Delivery-date: Mon, 14 Dec 2026 08:32:50 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd0YE-001okV-00
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 08:32:50 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 77655200183
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 08:32:49 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=xrqBUMS+;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=Z2Hq+4iv;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=URF8jdYn;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797233569;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=rSlcBrDvBA27c6cu3hfhy7GwmlnxeIJI0AKE/hSBtWU=;
	b=FT3zdY9B+cNWJHe+ZoTc4ZzLqImLhsZpXN7zOzCFAT8LjurGjlWVqs7iOQeEwAYnJdJ8h4
	Xmjhn9fEic0kMLQ4vEUsLELNXJO1cwEb76A4DpICuHalKcZq5cnuJq9FktXQr+i63iOy9l
	dQFvWOSE7pPe2PD+nNG1i3LqwOc/uIrWK33T7Sf1Edg6EUgmhogvf7jPw2/f0VpxL/cisy
	1Te/Gil37wvYL8NmGO5HlDGJzVVimRFTO/kD3qH/5JT5S/uoZRin8KRWIBzod4OPYt1UPj
	zEvBPrfUkeH4xEzlg9x5JwAnqRugPWQrFYqhjpNYmbPavr+G4YoYoLZVOGr0aw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=xrqBUMS+;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b=Z2Hq+4iv;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=URF8jdYn;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797233569; a=rsa-sha256;
	cv=pass;
	b=XJoCMvZi6lEB4cWLQn42IESJLsEvVbhRlQVafzUDNrGkzSBF3QH8RTxGYifnmQo8NOfWF2
	GvzI/hqinRcRb3yUmoMg9hdvSsOLOsF5/HYQ5uAs1vxO413QMcpq+8uZFllmX1yC34O28z
	Tv3bPlrIZCtfuJ5dNg1utwsrOTwqtWhKygSDinoR1ObKxrsFopIEduxg022khD7JHNIoYP
	rjnoi8pt01C58s0tuLgpPU9LMEqrp4xXeP3AuxtJDCYPteuGJ90ocB2zg7QH/n2UhOQfss
	TcTyFNcfrvtKZqMkQMKF7Mc+iQrQsYeuqUczDmIAgAy9Fgc52vICIBroN0yMYQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Reply-To:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rSlcBrDvBA27c6cu3hfhy7GwmlnxeIJI0AKE/hSBtWU=; b=xrqBUMS+Iuh93+5jV+rKpAvt0t
	EVXUF81JQJPiRYhZ9Vs8wKePtrcn7k21dzHwhuoyxwHrsyvWwSRVsqwVuo4f/mnbUViWQsz9+hgeJ
	8r3qBxmuMEMw1QJCgSjqvAk/m3S5zoA62qFqbRjnKFk3epSpmPdhAgGCcc2s3w7zYI3EymAt8+I1h
	cLmxK/frEqHCScpPx3e7DtnPYsDwzyrQmBTzsEkTR+H1/Zx8uUJucyPXetoixEUvT4B/wtNjzJnul
	qOoo3FSZpu9vXs/f0HJ8ITtFGdvef26HkbI5BK2THrfI9ntWS3dLqdgGnyZPi0PXIjMCvhtBpE2LS
	AUXC8yjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0X7-00000006UK8-3mIS;
	Mon, 14 Dec 2026 07:31:41 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0X4-00000006UH4-3PhV
	for barebox@bombadil.infradead.org;
	Mon, 14 Dec 2026 07:31:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Date:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Cc:To:Subject:From:Message-ID:Sender:
	Reply-To:MIME-Version:Content-ID:Content-Description;
	bh=rSlcBrDvBA27c6cu3hfhy7GwmlnxeIJI0AKE/hSBtWU=; b=Z2Hq+4ivKZYRGIzvnyoZ3MpryM
	6Kc4cBEVkKo6dMF9ZJXk9rUF6V7unvikS28RDI8PCRt9HpkrZSe34bYOcz0mchuYdSNGfuvbwHrh/
	ll0F2JK7TteffGZxEoWrJm9hIj3gwGTq9m1ntffXvT5XuWpxCcpSyNZeToqvMg/zruawGBpQYYiRz
	yZQ2CV0J++xqMHHhb42OL6V9IVp32hW1i8b2QjDVvQsaIk3SYgJcxBbeOEQt7LxfNAhtuQsMplX+v
	k1tf4nvjsRFqtCZ44itS5/flsvo4EdPAV8lwOB0AQ92sNkmnyA6mwp5dJLbv0hjOd/BRCavsVj8Id
	6dZVE4uQ==;
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0X1-00000004NbB-2WpG
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 07:31:37 +0000
Received: from [127.0.0.1] (unknown [IPv6:2a02:560:5c0a:3200:9ebf:dff:fe00:fdb5])
	(Authenticated sender: sha@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5EED320065B;
	Mon, 14 Dec 2026 08:31:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797233493;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rSlcBrDvBA27c6cu3hfhy7GwmlnxeIJI0AKE/hSBtWU=;
	b=URF8jdYniABEznGGsUPegTkxMHWumbSTTyXXs3oCwAR7diA7FOWGO7p0PFbuKsHxm6OHsH
	OR8LY2eyhbWxtWPDIPG904jRrzCZGZr+BKNwNni551DkilTArlUlHEN2HJJCwO/BlePC1v
	rqN8HN71UahuwuPkm3FxC2NyDAp8WkyFcbzjmC1z14r/OsWxy1Cp0508wMg+qLQ0GEVOkP
	hYStPWh0oDxRcHK+Kdpaw+8fu7nP3CAABfWnWxL13wUHh2sYBbOtv69FGd0QNgHJpzX8Wc
	PSI3W1ya6iiYyuDjpEjj1/iWqT9mKO8x93aLGKyTgovPTP77njBtnZMLttLC/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797233493;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rSlcBrDvBA27c6cu3hfhy7GwmlnxeIJI0AKE/hSBtWU=;
	b=X6mBySi+cR/I8kjAkuMI1GfzKl5px3qtneLZMhI764qJtVJYz4ee1oJDEiSv9YvcuhJTpS
	gCQeSv5xJmQXytl1+Llb8a38u+ge3K7hUzKz9vBTpDM/imebj0VClUebEODJ57MPf01TdI
	WMhUSj7uPDqIXtA3gpACxccWMLYaVp7sfkuOejfv3xmEEoeCy/fiDjB4jVQSBYwTEiclVR
	9AuKM5HliZdA5ecBDykAbW2+waQwFWIdCcgmIjsZjLfVejhTiVrez4vWIajS97GaQ0GFh/
	IwSwCRY4JeepfJschlc+DJBFyni/rI/Igu27CI7GTbb+3/1oLc4CvJncVcWwLA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=sha@pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797233493; a=rsa-sha256;
	cv=none;
	b=HquOQMawFWpXL+y67ymF8P1qJBWRkhQNVn1LvE8+u77M6TLTaaw2Ejcuul6bgi48ju1x4r
	jVVhY1c+dTbFtQz5I0jUxdIaNYH4r18N9yC9Bx7PO/4sL/XzN0yd7VBdj3YPAe4aN7I6+N
	rOaAMP5qPn1IGwTR+AsezFtx+fOtyv62ZSeD7iACmVluF7vKQWf/RH06reCDvF+qWFWb+s
	BuzCvA0GQTLh8fmvtjld6845/PzemOFwUyPMW84jgl6FXuCqmbpJqHgbt7DjKlO/sC4G1C
	KLDP0HzJLYMooIEKchROmkh5aIjjZzG/NU65LOy0TtAqih+LlFMTSkr6NywS9g==
Message-ID: <a0fd5675-dc75-471f-a42d-52a970f80714@pengutronix.de>
From: "Sascha Hauer" <s.hauer@pengutronix.de>
Subject: Re: [PATCH 02/12] ARM: socfpga: debug_ll: take the UART address
 from the registers of the SoC
To: "Steffen Trumtrar" <s.trumtrar@pengutronix.de>
Cc: barebox@lists.infradead.org, "Steffen Trumtrar" <s.trumtrar@pengutronix.de>
In-Reply-To: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-2-51c5f0c114f3@pengutronix.de>
References: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
 <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-2-51c5f0c114f3@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 07:31:32 +0000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_073135_668406_FEA9ED68 
X-CRM114-Status: GOOD (  22.30  )
X-Spam-Score: -0.9 (/)
X-Spam-Report: Spam detection software, running on the system "desiato.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 2026-12-10 12:25, Steffen Trumtrar wrote: > Since commit
    729315bd487b ("arm: socfpga: get rid of UART address for > low-level debug"),
    debug_ll takes the address of the UART from > <mach/socfpga/so [...] 
 
 Content analysis details:   (-0.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
X-Rspamd-Queue-Id: 77655200183
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-62.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	MISSING_MIME_VERSION(2.00)[];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2001:8b0:10b:1:d65d:64ff:fe57:4e05:received];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	RCVD_COUNT_THREE(0.00)[4];
	FORGED_SENDER(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	FORWARDED(0.00)[barebox@bombadil.infradead.org];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FORGED_SENDER_FORWARDING(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	MISSING_XM_UA(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	DKIM_TRACE(0.00)[lists.infradead.org:+,infradead.org:-,pengutronix.de:+];
	RCPT_COUNT_THREE(0.00)[3];
	R_DKIM_REJECT(0.00)[infradead.org:s=desiato.20200630];
	DKIM_MIXED(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 8otsnurx65gh83qrehgckndszyq4heaj

On 2026-12-10 12:25, Steffen Trumtrar wrote:
> Since commit 729315bd487b ("arm: socfpga: get rid of UART address for
> low-level debug"), debug_ll takes the address of the UART from
> <mach/socfpga/soc64-regs.h> on all SoCFPGAs. For the Cyclone5 and the
> Arria10, that is the branch for the 64 bit SoCs other than the Agilex5.
> Its UART0 at 0xffc02000 matches both, its UART1 at 0xffc02100 only the
> Arria10: on the Cyclone5, UART1 is at 0xffc03000, and
> CONFIG_DEBUG_SOCFPGA_UART_PORT=3D1 wrote to nowhere.
>=20
> Take the address from the header of the enabled SoC, cyclone5-regs.h,
> arria10-regs.h or soc64-regs.h.
>=20
> Fixes: 729315bd487b ("arm: socfpga: get rid of UART address for low-level=
 debug")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
> ---
>  include/mach/socfpga/debug_ll.h | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
>=20
> diff --git a/include/mach/socfpga/debug_ll.h b/include/mach/socfpga/debug=
_ll.h
> index f10e6910ff..9b9fc7032b 100644
> --- a/include/mach/socfpga/debug_ll.h
> +++ b/include/mach/socfpga/debug_ll.h
> @@ -4,9 +4,22 @@
>  #define   __MACH_SOCFPGA_DEBUG_LL_H__
> =20
>  #include <io.h>
> -#include <mach/socfpga/soc64-regs.h>
> =20
> +/*
> + * The UARTs of the SoC, as CONFIG_DEBUG_SOCFPGA_UART_PORT picks one: wi=
th
> + * several SoCs enabled, the first of them, as the defaults of the port =
in
> + * Kconfig.
> + */
> +#if defined(CONFIG_ARCH_SOCFPGA_CYCLONE5)
> +#include <mach/socfpga/cyclone5-regs.h>
> +#define __SOCFPGA_UART_BASE(num)	CYCLONE5_UART##num##_ADDRESS
> +#elif defined(CONFIG_ARCH_SOCFPGA_ARRIA10)
> +#include <mach/socfpga/arria10-regs.h>
> +#define __SOCFPGA_UART_BASE(num)	ARRIA10_UART##num##_ADDR
> +#else
> +#include <mach/socfpga/soc64-regs.h>
>  #define __SOCFPGA_UART_BASE(num)	SOCFPGA_UART##num##_ADDRESS
> +#endif

Instead of this first-one-wins heuristics it would be great to have
explicit per-soc entries, like done with DEBUG_IMX*_UART /
DEBUG_ROCKCHIP_*_UART. With that you can enable multiple SoCs and set
the UART you want to see messages on independently.

Sascha

--
Pengutronix e.K.                           |                             |
Steuerwalder Str. 21                       | http://www.pengutronix.de/  |
31137 Hildesheim, Germany                  | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686           | Fax:   +49-5121-206917-5555 |



