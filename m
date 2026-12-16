Delivery-date: Wed, 16 Dec 2026 10:37:39 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdlS7-002Vzh-1x
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:37:39 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 06A42201A2A
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:37:39 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=i2oroKp0;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=RJnh9hcV;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797413859;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=SGj8sBDjUEbCducIjBfiFZmVGWhuqsO1s6LvcgxAXmc=;
	b=Kwdd9C5trkpKrggtm+PBT1622d1iKZ+mp9qowuSu0sIv+SoNDmmeRd43B1aP+eO/UpHu5N
	zIjUNZHc4sloyCU6WOxXYtnBcAKPOnUE9K43MjDk+zjEd/DHwcc97n0a3UDsrCU8F4FCAe
	mMfr82w3S8vWn3RfPv2M3C/pW+CYW05yW5M4Z1sT7ET18lZ9heMmkRSTGCvdu3hUoP4xA7
	QMCeHp65hTG2PQMCwNEAOibUBoGQXTqBscLkCUxLhqSAv+RST5ioTTj+JfG+JzEjpKkglh
	UppNzr0E700ns1hitQR+wH0R79XgI6vNZXdAPc3slyFB3bb7olytEypXnWnTIw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=i2oroKp0;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=RJnh9hcV;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797413859; a=rsa-sha256;
	cv=pass;
	b=Cpize4pbaLPQ3q55ZzY1YEpgdZl15NReZXwIXWUmmrVgaO+img9ZpTnEdqdTuAZwJ/SX7E
	jfX2ayeunswZVJLUiQKyZU5QVY4tkhs+5q1eLop4DW6nbheC7J93uwVgzMQZNUTlIHQ2xV
	ivmEtqEnwxCuSLFzIzNLOVEba8GzaCMqm2jwyuiWDvXKQqlXa/feuV/Vrp5CzfJXXX62wk
	n02MwpCeLHioFx1q+kaROjqQYg+a1b1fatP6KL0zu8UU1vqxUs3KHeH2plMB8QCFJit3Fd
	/m32oy07ALb2DPAkdO2Z1jzUPZLL4VwBmEAlxWX+cviLPE3toaSG8LPCU9GonQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SGj8sBDjUEbCducIjBfiFZmVGWhuqsO1s6LvcgxAXmc=; b=i2oroKp0vb2451
	imhkhqUtZAk+k8c1KrNJUR9/YXxXfgiobMtzrDYesiX/w1+TLZkoHqswTC+W8UFGN/lbHBuET60yj
	c3nj/8HxZ+YdcNZbtOKugw1izMSB4ct+cKe+noHqzMY2FRDrvti82GzAur0RIuHFGz1LH3+EUa9SS
	EWZVFdfKuywnZx3x7qCiZw50SVdd9e5Nv02MeLA9J/CEUeVNa0LVi9m1Cy/L5qkeUPU0bFvpFkguR
	VfNH9HGKY0YY+LINjRUOlpZ5zKxZ1lDjn00a7E1Nz1fHzp7y9uWS/4tAyx+dqvK6h+fx7pBGbeGWi
	LxAHV0VvxsnYoY9mOg4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkoJ-0000000D1uA-1GuJ;
	Wed, 16 Dec 2026 08:56:31 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkoF-0000000D1t7-2bwN
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 08:56:30 +0000
Received: from dude02.red.stw.pengutronix.de (dude02.red.stw.4.pengutronix.de [10.17.1.16])
	(Authenticated sender: relay-from-dude02.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1776220128A;
	Wed, 16 Dec 2026 09:56:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797411384;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SGj8sBDjUEbCducIjBfiFZmVGWhuqsO1s6LvcgxAXmc=;
	b=RJnh9hcVO1gWC83rK0wGIIOXZvao4TVsdiZT2TTbVEh2HE4MO3g6k16gTdTA3v8z2pBsSB
	JNogt+4DeJjSEPyBotMbTje9eXIdSJJUR5ua6+IAVAXACKDR5JNcDBZ+HmfRdxC/NGXUxb
	Cw9sxX9l6Ruo36x+gYQATF3WoAVt5M8r4XY3A0Hed9QyaPVyDHH7DKpOv102cndTGH5zrH
	1bPMYhFfplManlKlkYQx+4ruSCXdu9yfcZ6+1+heBEyoPUYa37iPGS69REVXJFzpfvOhiG
	M7uttd9mXQmvkZaZM97jGzGndfTHOvB/FjX7nqWVXL8RAFS1pGTkM2Eqqnm+aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797411384;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SGj8sBDjUEbCducIjBfiFZmVGWhuqsO1s6LvcgxAXmc=;
	b=T6+7O2EutzPd7Ir9ZX9M1S2inXV6Orywt4ahQg8mZIul7nq49q54ggoC1cgy0ea7pfQ1hq
	Q0S0dY4oCriPq7jjo8G2761Ou69R4zwHU8QWXQbdSHF83Lb0noBMcKffBP/0vFypkFaOYe
	FADaLoD6iH6xqg7dwg/uIy9zP4USLHoIOu3NjN6JXUDI7fuRmtmodzzbrV1nPJEqB49lIW
	JGKAGqbujAzziktbV9+q1WWk0vvTeEUUUCWxiwMgpz+Z6JMsLCsI9XCGAFIl21QF1NXxAT
	4smlYmXxc1ONSmspIAcF6e9jD+EKM82rQwGzuy+yvoilEjzzZsWdghVi5lwglA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude02.red.stw.pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797411384; a=rsa-sha256;
	cv=none;
	b=AirAoCeQaRRvS8ZxPIhbJjpe54XZbulL7RhYfdhxcyFvQTTbgq7pnjr5QIJ0QwN8/avJHz
	YZKkjghX+GFhdDD5D2BWqdI7h4iq/OythqRCRLAv+36ou0gq84PYxEdLNktv82SjrSac2m
	D80qdhjakJEpUKetP6jaN9ptLdhmLvMLZI4TrxZBRFNzYu3ozKYit6xlnY8SSsCdRi3Ylg
	mrclrFOmYrCVdOBHjFycBdQRv9VCu368QTG3ieQa4a+CDuq+YyHEfL3tFI3LNt/9Fl/d2x
	UppF+Zw7U2RnHRVgr0o9PG3SWlyXx+0UGreFoSaPBBZpabq1DKfv538I7NFaag==
Received: from dude02.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude02.red.stw.pengutronix.de (Postfix) with ESMTP id 0C8E7FF88C;
	Wed, 16 Dec 2026 09:56:24 +0100 (CET)
From: Sascha Hauer <s.hauer@pengutronix.de>
To: barebox@lists.infradead.org, 
 Alexander Shiyan <eagle.alexander923@gmail.com>
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
Subject: Re: [PATCH 00/17] remove leftovers of removed architectures and
 SoCs
Message-Id: <179741138403.2965597.13756891429147745920.b4-ty@pengutronix.de>
Date: Wed, 16 Dec 2026 09:56:24 +0100
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_005627_983863_881EF579 
X-CRM114-Status: UNSURE (   9.01  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On Tue, 15 Dec 2026 17:10:19 +0300, Alexander Shiyan wrote:
    > Several architectures and SoCs were removed from barebox, but parts of
   > their support stayed behind: documentation pages, the last drive [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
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
X-Rspamd-Queue-Id: 06A42201A2A
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.51 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
	FREEMAIL_TO(0.00)[lists.infradead.org,gmail.com];
	FROM_HAS_DN(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[4];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: h5kni356jtrgriffk1kwc98qcgzxkscr


On Tue, 15 Dec 2026 17:10:19 +0300, Alexander Shiyan wrote:
> Several architectures and SoCs were removed from barebox, but parts of
> their support stayed behind: documentation pages, the last drivers, stale
> machine types, headers nothing includes anymore, and Kconfig options that
> can no longer be reached because the symbol they depend on does not exist.
> 
> Everything here is unreachable code. Rather than deleting it piecemeal,
> this series removes the leftovers in one go, so that a later search for a
> removed SoC name does not turn up false hits.
> 
> [...]

Applied, thanks!

[01/17] doc: remove documentation for removed boards and architectures
        https://git.pengutronix.de/cgit/barebox/commit/?id=472feb8d9109 (link may not be stable)
[02/17] ARM: digic: remove the remaining DIGIC support
        https://git.pengutronix.de/cgit/barebox/commit/?id=d05409c3d85f (link may not be stable)
[03/17] ARM: nomadik: remove the remaining Nomadik support
        https://git.pengutronix.de/cgit/barebox/commit/?id=6038033ff0c3 (link may not be stable)
[04/17] ARM: uemd: remove the UEMD clock source driver
        https://git.pengutronix.de/cgit/barebox/commit/?id=5c4de38b7bbb (link may not be stable)
[05/17] gpio: davinci: drop the reference to the removed ARCH_DAVINCI symbol
        https://git.pengutronix.de/cgit/barebox/commit/?id=33a6d0e82a1a (link may not be stable)
[06/17] usb: musb: drop conditions on removed architecture symbols
        https://git.pengutronix.de/cgit/barebox/commit/?id=6f7b7f8221f0 (link may not be stable)
[07/17] ARM: mach-types: drop machine types of removed boards
        https://git.pengutronix.de/cgit/barebox/commit/?id=70895c9e016f (link may not be stable)
[08/17] ARM: mach-types: drop machine types and helpers nobody uses
        https://git.pengutronix.de/cgit/barebox/commit/?id=051efde9d070 (link may not be stable)
[09/17] ARM: i.MX: delete unused mach/imx/iomux-mx50.h
        https://git.pengutronix.de/cgit/barebox/commit/?id=8659e0ee0352 (link may not be stable)
[10/17] ARM: OMAP: delete the unused mach/omap/intc.h
        https://git.pengutronix.de/cgit/barebox/commit/?id=7be9599f1c41 (link may not be stable)
[11/17] ARM: pxa: delete the unused mach/pxa/regs-intc.h and regs-ost.h
        https://git.pengutronix.de/cgit/barebox/commit/?id=0b752762bb6e (link may not be stable)
[12/17] ARM: rockchip: drop the unreachable RK3399 debug UART option
        https://git.pengutronix.de/cgit/barebox/commit/?id=41e504005331 (link may not be stable)
[13/17] ARM: rockchip: dmc: remove the leftover RK3399 support
        https://git.pengutronix.de/cgit/barebox/commit/?id=baed6adddf21 (link may not be stable)
[14/17] ARM: rockchip: drop the now unused rk3399-regs.h
        https://git.pengutronix.de/cgit/barebox/commit/?id=0da14f49e5c6 (link may not be stable)
[15/17] clk: rockchip: drop the unreachable RK3399 PLL support
        https://git.pengutronix.de/cgit/barebox/commit/?id=212496e6c421 (link may not be stable)
[16/17] pinctrl: rockchip: drop the unreachable RK3399 support
        https://git.pengutronix.de/cgit/barebox/commit/?id=c2416dfb51fa (link may not be stable)
[17/17] amba: drop the unused device creation helpers
        https://git.pengutronix.de/cgit/barebox/commit/?id=c35246be66eb (link may not be stable)

Best regards,
-- 
Sascha Hauer <s.hauer@pengutronix.de>



