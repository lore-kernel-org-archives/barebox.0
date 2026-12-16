Delivery-date: Wed, 16 Dec 2026 14:16:09 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdorZ-002ZRT-2E
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 14:16:09 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 18BD72022B4
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 14:16:05 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=rb9vjbSI;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=E7HvzhYF;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797426965;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=75O6oVGJoRp6jhyLq00fKqVh3OK+zL+xlgdDgyafjJk=;
	b=VkHGJW7m8lfZfWE/DHmJxzDwE6ce6OhCG1ecnU1r0VjPO6FhKe8lXZGQ+GFiUZBEON0/a3
	5t4+Gr3Q0yTdDO4I5DEeB3cAZE0xnPW/IaDe9SYk7/lhTZZSLIBZ6sFmzoZPot5FAVn1ab
	POMAx/2xFmVL7EW9ZVSyfD3yWO32E8Bq9qTegUyGGDtDMV2SwCoIfayIMVyWNGaGMP615r
	NCKlZ0cBjrRGGVtAYd6DgymyIUx4zuWNadyrE1sEv6DVEz9PfQpqu152GiYnaqE1wYYYhG
	lPmCaurvv4Q8b3rvrYVmvPWbCxBfr//7ptPu4vNRI4g8Ta2BKX5VdS3mC+6MFw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=rb9vjbSI;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=E7HvzhYF;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797426965; a=rsa-sha256;
	cv=pass;
	b=YwPATOkq+VmZIiAJOtSOtZv+gMhKAuoz9hy1m0pXyg50AjrguSAIYr/Z4T55qrTPrYSO+a
	gGe7h9vJw7NX3Z72snWtMImnqA8SzEMTUC5PJ0sG4r/FiiKcW+a0znpt0oCGAPgkqQB6cb
	Ao5gdY4ZIJXT6tPZPpZhcgWH7WGKtwQzGgEauaCo+sbmnYMjy9++ovwcJiwt/djYB3fYOu
	n4X+FPVJen8iMH0wRkIgm/rCl2+yT8Z89f/VOc7MJvuYsWppIAm/nzBqWOzscvGLQ0rXZL
	yqOgUA+RkYIuvP11WqTbFf7Hs/XmYMIuzTv/CHKTmx9vIeqh9Qm69CdUsMba9Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=75O6oVGJoRp6jhyLq00fKqVh3OK+zL+xlgdDgyafjJk=; b=rb9vjbSIVBl0Vw
	3RFEPKh+FChCRe2pCQ1V+gWoZmVxAlvSaoldOFI0EhR4UQDJLwJJqvKqvsOQzeg7FHt7O1Hb1SocE
	D2/2EyF21e29AIgVEIK4IBNJe9RoFU0FuyPPUT242VymsFqj+furQj/u7sV102KaIrNjh1KroYWn3
	TlVtlZ6R3gllRWt2yB75s7KXGwEv1W311cliTHdduDolL2zehhXXErUINT8P9pDuLhgUoRwyreNvr
	Rvki5meZh5q8BItxk6t4++B88GDurfMQHN+6Eu8FyX0VgWaUC9EKwKt0VSSkcrqACmsTDZLFHZUMo
	aeJgpQVuut4/IJIuhyEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnvx-0000000DgfY-3Sr1;
	Wed, 16 Dec 2026 12:16:37 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnvu-0000000Dgem-112J
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 12:16:36 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 68FD5200210;
	Wed, 16 Dec 2026 13:16:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797423391;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=75O6oVGJoRp6jhyLq00fKqVh3OK+zL+xlgdDgyafjJk=;
	b=E7HvzhYFAhfKssVP9h0GIo7aq7OKIAyr+IUOoMva4kewv4jxqru7Y6iw0XxMBFrDbtCSSX
	i29jG00pgK6G/cjgDsKcR8C22zxB0PlOYV7jw2IB4YHCnMEigci8Fe4iTEhslrnkgLb11a
	OGZRmc5HO/jd8UUSholM3ovU/7ODrxWmyP49IIHg3lZ3lqOWYT9S7X0g7bKMwkY9AfQdR0
	+dN0Ja6ukk4yG0cafAq/4yft+EGPnVmMb15kPaIo74mYtd7GTuv65VJenCutVGgCMvtLQt
	nBAnIk7xlD8TbLNoPRMvQtCOPcp0EnlisDMAecGG1cmv5uRK6xN822lZeuVS/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797423391;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=75O6oVGJoRp6jhyLq00fKqVh3OK+zL+xlgdDgyafjJk=;
	b=C4nWDej2+yO2q8U31S8QUVbTw+pn7rwh3TLDGkkKgHKtj0grWrvdbh75bSKbk6Y3B3TBiD
	vUFxLlbte6IXeUrKB6WWmDBAtekAQt+nTZLauR3QpP5ueINnp4Rmn8ZMYP4fTyXAe8zFkj
	94ci35y/8dnHn4WfUZTWGovhqNCmnD8/MzSm8TEYI/Cawn5fqN6L5rF90YVImMzD+467o8
	z/KUvqFEkDN7O1qWrKnFiqgxeVT1R6NP4WMKZPBUK7xribb69kxCVzjnCKhBJJ+lvmcezQ
	fpTHsIrFX5mTs9Z61aFYK5V3d/jh5plJgSInZMpojbaQKIeb36mEfCQxNchFdg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797423391; a=rsa-sha256;
	cv=none;
	b=RpLGDZ6hYnEOjQY6Fs/cQnlrV6D4QcEhxU+2OrKC0HPMMF6MtS19l+QWB22I1t2DA6MMKp
	e2esxa4hzd/Q4DrFJ8+/BqxTXim5BGJ/D7O1dx5WRDVNPrqJRgd+KburVS9LqY29uikMtX
	ZKjCeGfcb7T9lGIvpdnYRLd+zmDNMOO8ZqzN5hLFNSot12bk3ZUC3Q4NOLWmEhiFkIDZrp
	H/axjSqLe7MY6K9MGiZ3YFHjUb7BBf7TxJT9SPTjXLmqvQFpRdAS6TwESvmMhx6AoOGmNZ
	BXoCmHfknB3H4nUEBaI7WHNZLtLx9tWACuEy/0Q9XzOqga/jetZRyYDhXL7ISw==
Message-ID: <55ef6dec-6fe8-45d1-9203-6eeff95b000b@pengutronix.de>
Date: Wed, 16 Dec 2026 13:16:31 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [ANNOUNCE] barebox v2026.12.0
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
To: Alexander Shiyan <eagle.alexander923@gmail.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: barebox@lists.infradead.org
References: <d69ae298-cf0c-4e9b-8158-4d1622943c0e@pengutronix.de>
 <CAP1tNvScyMEfHedSdXSLJkdd-HsHkctFeZHS5AJovXB6phfHkg@mail.gmail.com>
 <8c5b5866-f211-4c59-917f-06b1b6533b95@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <8c5b5866-f211-4c59-917f-06b1b6533b95@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_041634_751684_C1B10589 
X-CRM114-Status: GOOD (  26.73  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi, On 12/16/26 11:06 AM, Ahmad Fatoum wrote: > > > On 12/16/26
    10:57 AM, Alexander Shiyan wrote: >> Hello Sascha. >> >> New warnings after
    merge 2026.12.0: >> shc@gentoo /home/ARM64/barebox $ PATH=$PATH: [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
X-Rspamd-Queue-Id: 18BD72022B4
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
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com,pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: h1pkki47tqcm4jea8m3kwgc9tazxu7w1

Hi,

On 12/16/26 11:06 AM, Ahmad Fatoum wrote:
> 
> 
> On 12/16/26 10:57 AM, Alexander Shiyan wrote:
>> Hello Sascha.
>>
>> New warnings after merge 2026.12.0:
>> shc@gentoo /home/ARM64/barebox $ PATH=$PATH:/usr/local/usr64/bin make
>> ARCH=arm64 CROSS_COMPILE=aarch64-buildroot-linux-gnu- -j22
>> SYNC    include/config/auto.conf
>> UPD     include/generated/version.h
>> HOSTCC  scripts/dtc/libfdt/fdt_overlay.o
>> scripts/dtc/libfdt/fdt_overlay.c: In function ‘overlay_fixup_phandle’:
>> scripts/dtc/libfdt/fdt_overlay.c:446:21: warning: assignment discards
>> ‘const’ qualifier from pointer target type [-Wdiscarded-qualifiers]
>> 446 |                 sep = memchr(fixup_str, ':', fixup_len);
>> |                     ^
>> scripts/dtc/libfdt/fdt_overlay.c:456:21: warning: assignment discards
>> ‘const’ qualifier from pointer target type [-Wdiscarded-qualifiers]
>> 456 |                 sep = memchr(name, ':', fixup_len);
>> |                     ^
>>
>> Thanks!

Your fixes for them are in master now:

4ed2e8380b4b ("scripts/dtc: fix discarded const qualifiers in
fdt_overlay.c")
3d0885bfbc16 ("kconfig: fix discarded const qualifiers in confdata.c")

so it should be resolved for next release.

> 
> CI builds with CONFIG_WERROR, but it only applies to actual barebox code
> and not build/host/target tools. We should perhaps fix that for the next
> release.

Here it is: https://github.com/barebox/barebox/pull/137

It wouldn't have caught your issue, because your Gentoo has a newer
glibc than what we have in the CI container, but it may catch other
issues in future.

Cheers,
Ahmad

> 
> Cheers,
> Ahmad
> 
>>
>> ср, 16 дек. 2026 г. в 12:43, Sascha Hauer <s.hauer@pengutronix.de>:
>>>
>>> Hi All,
>>>
>>> barebox v2026.12.0 is out. This release has 393 non-merge commits from 12
>>> contributors. There are some changes to the release mail format. I skipped
>>> the individual patch summary this time in favour for a more detailed summary
>>> of changes. Also I dropped including the migration guide in the release
>>> mail, check it directly at the link provided below.
>>>
>>>  Here are the highlights:
>>>
>>> Security:
>>> - A heap overflow in the FIP parser (fip_image_open()) is fixed. Corrupt FIPs
>>>   with duplicate ToC entries are now rejected, and the parser got a fuzz test
>>>   (GHSA-xr36-vh7x-r97f).
>>>
>>> Rust support:
>>> - barebox can now be built with Rust code on ARM and sandbox. The series
>>>   includes a global allocator, a log crate backend routed to pr_print(), and
>>>   vendored crates. A rust.config fragment and a sandbox rust_defconfig are
>>>   provided. The new rustlog command exercises the log support, and CI tests
>>>   multi_v7, multi_v8 and sandbox with Rust enabled.
>>>
>>> Booting:
>>> - devboot is now implemented in C as `boot -D`. The devboot command remains as
>>>   a shorthand.
>>> - Boot related globalvars (global.bootm.*, global.linux.*, global.of.*,
>>>   global.boot.watchdog_timeout) are snapshotted before each boot entry and
>>>   each bootm, and restored afterwards. Changes made while booting no longer
>>>   leak into the next boot attempt, so the .dyn bootargs infix is no longer
>>>   needed.
>>> - When barebox runs as an EFI payload, it gets the new global.efi.bootargs
>>>   for bootm'd EFI applications. It now always shuts down before starting
>>>   them, and EFI zboot images are treated like other EFI-stubbed kernels.
>>>
>>> Clocks:
>>> - The clk_ops::round_rate callback has been replaced by determine_rate, as in
>>>   Linux, and mux rate selection now rounds down like Linux does.
>>> - A new clk_assigned_check command and the scripts/clk-dump-diff script
>>>   compare clock trees against known-good dumps to catch regressions in CI.
>>>
>>> Architecture and PBL:
>>> - The PBL to barebox proper handover is unified across ARM and RISC-V.
>>>   Memory, stack, guard page and the ramoops area are now taken from a common
>>>   barebox_layout.
>>> - ARM now unmasks asynchronous aborts (SError on ARM64) early, so stray
>>>   aborts are reported in barebox instead of later in Linux.
>>> - RISC-V builds now link with LLVM's lld (ld.lld).
>>> - Memory ending at 4 GiB is handled correctly on ARM.
>>> - KVX support has been removed.
>>>
>>> File systems:
>>> - Many fixes came out of file system fuzzing: reference counting and leaks
>>>   in the VFS, and bugs in fat, cramfs, uimagefs, bpkfs, ubootvarfs, pstore and
>>>   ramfs.
>>> - Absolute symlinks are now resolved from the root directory, and ln accepts
>>>   -s.
>>>
>>> Drivers:
>>> - New pinctrl drivers for Amlogic A4 and Meson G12A, plus a generic pinctrl
>>>   parser closer to Linux.
>>> - Many USB fixes: xhci on big endian, route strings for devices behind
>>>   hubs, and mass storage with large sectors.
>>> - Marvell Orion/Kirkwood NAND works again and is now called nand0.
>>> - dm-verity hardening.
>>> - A mipi_dsi command for DCS experimentation.
>>> - An OP-TEE core memory isolation selftest.
>>>
>>> Device trees have been updated to Linux v7.4-rc1.
>>>
>>> Some of these changes are not backwards compatible: async aborts, boot
>>> globalvar scope, clk mux and round_rate, devboot, EFI payload bootm and
>>> load options, the legacy bootargs fallback, absolute symlinks and the Orion
>>> NAND name. Please check the migration guide before updating:
>>>
>>>   https://www.barebox.org/doc/latest/migration-guides/migration-2026.12.0.html
>>>
>>> Thanks to everyone who contributed to this release!
>>>
>>> Have Fun!
>>>   Sascha
>>>
>>> --
>>> Pengutronix e.K.                           |                             |
>>> Steuerwalder Str. 21                       | http://www.pengutronix.de/  |
>>> 31137 Hildesheim, Germany                  | Phone: +49-5121-206917-0    |
>>> Amtsgericht Hildesheim, HRA 2686           | Fax:   +49-5121-206917-5555 |
>>>
>>>
>>
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



