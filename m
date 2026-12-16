Delivery-date: Wed, 16 Dec 2026 11:07:40 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdlvA-002WQJ-2G
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 11:07:40 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 2C6E1205A25
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 11:07:40 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=3ArT+Z9g;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=IDDxb9aU;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797415660;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=9J3F2m89GjWW6P2UDLaIr7KIcuFUXDB6PDTW7ygTS/A=;
	b=JBoR1t0MOSS/bpHsYXYNxF95cnm6fjBZ713nmKSFOF/b573McaACzGGtIfQvSlyC2vu91M
	n7Zt8a3frVRuWE5s6WAThgiyQBzCKYh0A3YlzmdeNFngD+YyHDpqQnpeDxi1BV7yfxci+s
	3O47hkGNPDxZUjyhjNhkf1ot8gULL7+Z+azgX9ZZI2kej0SUCyBzM9NhFZeTibjDILGQN+
	NiEU/hkS/vEr1C6aURfpougvkGsgAtpNZceGAbJk5NjnfD7T9h1SGsf+8IQ4UK30TfEbXV
	YxqO61ADOMHGulNYlgBxGU7eNa+NrIJFjgMNcj1Y8Wvqkmr7Xwk+oB+Tjwa4UQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=3ArT+Z9g;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=IDDxb9aU;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797415660; a=rsa-sha256;
	cv=pass;
	b=g41EiYutAl3m0iNN1U8gbbnNcEZaO4g+xXrAJuf+G+UmxNdhYuH9DvPzZOValiOiSXCXRp
	cst1rZlbZI0EtJhvR6BMAO2aMC/UUh86MKu9qz92YZdV7TWoraKe346zFaoWf9CDvLSg7h
	3Rs5ljaY+NYe9jHwgbWKKQ/4FSTQyXgu5ppMJogUepd6vspEgLatAm4bJt2OyjnHfKp/6n
	q290wt2WTI8SaIoh6PlcrUuFQqswNl6UpwBzufsr+NtJ+YD0UQJZ0hbcBN8i/UGDeUkTO2
	1e3XuedqakHZCvEM09SEQrtrfG4uz19jJY3SpL3knI1N+lvs9HXBHxdrEqHTkg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9J3F2m89GjWW6P2UDLaIr7KIcuFUXDB6PDTW7ygTS/A=; b=3ArT+Z9grb/zii
	/kYGWq64CAGQmHMPVJ7N8UtccBi/5aXZi9UVLS8DAkCjKzeUGkggKh+8j/xMUH3UBlZ8QaDx7purb
	oDo1gRs91AwB8Vq5lEODCvDzQ84S1yl5X4IlO380v7KfjgWObyWpOjViFfRjwiGkZ/y0hJHi9AU9w
	H0/QNzhat/4yQVDeoel5dbRyyCR07NwyvKzY5Yia1Lix3Gbg4qmh7OIErEp+Xgw4znG8tIaX9jZj7
	PimFMysrk6p2A69sDt4CcZ9LJviiS75CuGlo8nmBmUoNHpZFwfzyl1rO8TjbuGyon7eic4anv5i0m
	MjuoKGdcVVRmMvxafOXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlu6-0000000DJeV-0Ujc;
	Wed, 16 Dec 2026 10:06:34 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlu2-0000000DJdL-3NqJ
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 10:06:33 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9BDC4205A4C;
	Wed, 16 Dec 2026 11:06:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797415588;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9J3F2m89GjWW6P2UDLaIr7KIcuFUXDB6PDTW7ygTS/A=;
	b=IDDxb9aURRnbzcyyX3MHIHf2sJpOk00JlXezk7Sqme4N8c3wo9LevxN0JW7URZ+kaUgTbz
	iIkJxv6+dEMAbal3cKYQvNxkklF1s7vRHSvcHJmVhzCe00oXg61c8j7TUPncQBxhPTFwRE
	vZioK89HiwjVC8YioDpI/vE0HAOUswnDeGsOybBnQcNeqd0h2gMxWUR1CERmA4Bm3VmAOC
	B8sZCJGxRVwt3qJLHAdeNbhDMPL6XYqWzlVYRLmnZ4Ev+gpXhSzF4cJLqXJRy3+Q+1NRe+
	zURSUMkO3yGsx7wE/tbzrp41Xmjt4qbrJsBxetW3IkNe9Ow3ANzP7+RbUmIi5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797415588;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9J3F2m89GjWW6P2UDLaIr7KIcuFUXDB6PDTW7ygTS/A=;
	b=Rzo6zpgAMB8Pm8EiQ0TtdAlTb4OGLegJNUDrqEzKD9/FfZ2Q7gUkTTqyBOIIcjSd/RvU06
	Ei6fXG5sugWRXY1x9fh+wcTl91kjqFfj2GD8GLi7eU8ps09Fw1qMw/1MsFGiclV9YRovSy
	Zf3TvPzyxIBJxo0Rx2QHH7MJna5pRXjeGvudCH8KxdY1cQAWr1XXpRaSSHKdI4Hqlb6yFU
	A807LQQThtYD31HKsjbp+LO9euXHLAXUvhwvFSCf0YbyePv4FPZG4ow6KZnUSyycifIlmp
	J7RoAW86zG1/XSJhuK+yrDYJygw8mn1lOGHV1VcRk80lnygb7EcOCzNX0CjtBw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797415588; a=rsa-sha256;
	cv=none;
	b=BczyPizZUUGrCAbMT59inw1PvT04UdIjwFpPqmW6Eb17U87DXwX39uH81V7jfesWB5qZsF
	C0IJFulL7ciHVZtBh46/8jwVwbRN377cV5DFGiiMj0nQZNxdlM52yyhAlM81iz1GtzdBso
	0vlXlpUX5iedC9aaURnIIuAZY4dMfXSSvEp7RHUZVVtHJ7y2C5LrrB0W7kEkoO3AcyvTie
	l19SUJi8nhd1l0/Z6/8Ah1sx4NqzUDDRe62+5/J5QRS7ZF9Qwq1sXCTfNn2Nq27QZa0nC+
	xqdxJIxIPaJsp0cJiCQCw5dSTICc/FG5kX6IQqe3A8n1dc0QJNMAHpR/30mC5w==
Message-ID: <8c5b5866-f211-4c59-917f-06b1b6533b95@pengutronix.de>
Date: Wed, 16 Dec 2026 11:06:28 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [ANNOUNCE] barebox v2026.12.0
To: Alexander Shiyan <eagle.alexander923@gmail.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: barebox@lists.infradead.org
References: <d69ae298-cf0c-4e9b-8158-4d1622943c0e@pengutronix.de>
 <CAP1tNvScyMEfHedSdXSLJkdd-HsHkctFeZHS5AJovXB6phfHkg@mail.gmail.com>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <CAP1tNvScyMEfHedSdXSLJkdd-HsHkctFeZHS5AJovXB6phfHkg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_020631_165400_684DA1E3 
X-CRM114-Status: GOOD (  25.72  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 12/16/26 10:57 AM, Alexander Shiyan wrote: > Hello Sascha.
    > > New warnings after merge 2026.12.0: > shc@gentoo /home/ARM64/barebox
   $ PATH=$PATH:/usr/local/usr64/bin make > ARCH=arm64 CROSS_COMPILE [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
                             [URI: barebox.org]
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
X-Rspamd-Queue-Id: 2C6E1205A25
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.71 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:900:1d::77:received];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	DMARC_NA(0.00)[pengutronix.de];
	TAGGED_RCPT(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FREEMAIL_TO(0.00)[gmail.com,pengutronix.de];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	FORGED_SENDER_FORWARDING(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCPT_COUNT_THREE(0.00)[3];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: umzkspfn5ns38isipca4d8toq8n8hdor



On 12/16/26 10:57 AM, Alexander Shiyan wrote:
> Hello Sascha.
> 
> New warnings after merge 2026.12.0:
> shc@gentoo /home/ARM64/barebox $ PATH=$PATH:/usr/local/usr64/bin make
> ARCH=arm64 CROSS_COMPILE=aarch64-buildroot-linux-gnu- -j22
> SYNC    include/config/auto.conf
> UPD     include/generated/version.h
> HOSTCC  scripts/dtc/libfdt/fdt_overlay.o
> scripts/dtc/libfdt/fdt_overlay.c: In function ‘overlay_fixup_phandle’:
> scripts/dtc/libfdt/fdt_overlay.c:446:21: warning: assignment discards
> ‘const’ qualifier from pointer target type [-Wdiscarded-qualifiers]
> 446 |                 sep = memchr(fixup_str, ':', fixup_len);
> |                     ^
> scripts/dtc/libfdt/fdt_overlay.c:456:21: warning: assignment discards
> ‘const’ qualifier from pointer target type [-Wdiscarded-qualifiers]
> 456 |                 sep = memchr(name, ':', fixup_len);
> |                     ^
> 
> Thanks!

CI builds with CONFIG_WERROR, but it only applies to actual barebox code
and not build/host/target tools. We should perhaps fix that for the next
release.

Cheers,
Ahmad

> 
> ср, 16 дек. 2026 г. в 12:43, Sascha Hauer <s.hauer@pengutronix.de>:
>>
>> Hi All,
>>
>> barebox v2026.12.0 is out. This release has 393 non-merge commits from 12
>> contributors. There are some changes to the release mail format. I skipped
>> the individual patch summary this time in favour for a more detailed summary
>> of changes. Also I dropped including the migration guide in the release
>> mail, check it directly at the link provided below.
>>
>>  Here are the highlights:
>>
>> Security:
>> - A heap overflow in the FIP parser (fip_image_open()) is fixed. Corrupt FIPs
>>   with duplicate ToC entries are now rejected, and the parser got a fuzz test
>>   (GHSA-xr36-vh7x-r97f).
>>
>> Rust support:
>> - barebox can now be built with Rust code on ARM and sandbox. The series
>>   includes a global allocator, a log crate backend routed to pr_print(), and
>>   vendored crates. A rust.config fragment and a sandbox rust_defconfig are
>>   provided. The new rustlog command exercises the log support, and CI tests
>>   multi_v7, multi_v8 and sandbox with Rust enabled.
>>
>> Booting:
>> - devboot is now implemented in C as `boot -D`. The devboot command remains as
>>   a shorthand.
>> - Boot related globalvars (global.bootm.*, global.linux.*, global.of.*,
>>   global.boot.watchdog_timeout) are snapshotted before each boot entry and
>>   each bootm, and restored afterwards. Changes made while booting no longer
>>   leak into the next boot attempt, so the .dyn bootargs infix is no longer
>>   needed.
>> - When barebox runs as an EFI payload, it gets the new global.efi.bootargs
>>   for bootm'd EFI applications. It now always shuts down before starting
>>   them, and EFI zboot images are treated like other EFI-stubbed kernels.
>>
>> Clocks:
>> - The clk_ops::round_rate callback has been replaced by determine_rate, as in
>>   Linux, and mux rate selection now rounds down like Linux does.
>> - A new clk_assigned_check command and the scripts/clk-dump-diff script
>>   compare clock trees against known-good dumps to catch regressions in CI.
>>
>> Architecture and PBL:
>> - The PBL to barebox proper handover is unified across ARM and RISC-V.
>>   Memory, stack, guard page and the ramoops area are now taken from a common
>>   barebox_layout.
>> - ARM now unmasks asynchronous aborts (SError on ARM64) early, so stray
>>   aborts are reported in barebox instead of later in Linux.
>> - RISC-V builds now link with LLVM's lld (ld.lld).
>> - Memory ending at 4 GiB is handled correctly on ARM.
>> - KVX support has been removed.
>>
>> File systems:
>> - Many fixes came out of file system fuzzing: reference counting and leaks
>>   in the VFS, and bugs in fat, cramfs, uimagefs, bpkfs, ubootvarfs, pstore and
>>   ramfs.
>> - Absolute symlinks are now resolved from the root directory, and ln accepts
>>   -s.
>>
>> Drivers:
>> - New pinctrl drivers for Amlogic A4 and Meson G12A, plus a generic pinctrl
>>   parser closer to Linux.
>> - Many USB fixes: xhci on big endian, route strings for devices behind
>>   hubs, and mass storage with large sectors.
>> - Marvell Orion/Kirkwood NAND works again and is now called nand0.
>> - dm-verity hardening.
>> - A mipi_dsi command for DCS experimentation.
>> - An OP-TEE core memory isolation selftest.
>>
>> Device trees have been updated to Linux v7.4-rc1.
>>
>> Some of these changes are not backwards compatible: async aborts, boot
>> globalvar scope, clk mux and round_rate, devboot, EFI payload bootm and
>> load options, the legacy bootargs fallback, absolute symlinks and the Orion
>> NAND name. Please check the migration guide before updating:
>>
>>   https://www.barebox.org/doc/latest/migration-guides/migration-2026.12.0.html
>>
>> Thanks to everyone who contributed to this release!
>>
>> Have Fun!
>>   Sascha
>>
>> --
>> Pengutronix e.K.                           |                             |
>> Steuerwalder Str. 21                       | http://www.pengutronix.de/  |
>> 31137 Hildesheim, Germany                  | Phone: +49-5121-206917-0    |
>> Amtsgericht Hildesheim, HRA 2686           | Fax:   +49-5121-206917-5555 |
>>
>>
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



