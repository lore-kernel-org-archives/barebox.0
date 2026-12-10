Delivery-date: Thu, 10 Dec 2026 13:13:11 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbd1L-000VYB-1U
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 13:13:11 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id E0CAD205C6A
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 13:13:10 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=cAaTtxhF;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Hp2iJwzQ;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796904791;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=WdgZsD7PyOS7lQH7O0ZDWqmbMZ8mV+gCh3cKdeBvCc0=;
	b=gesxRtH43D+jJ91LatRUuJW6GjefYob2BXYM7IvpbagBpw/a9EYKAJwOywLuUAqPHt0oOl
	JL1YxdMCyBM4xbzzH49eaJtgM9yzOMH+stEhA1AExhZ8asEzjUFqwyc9oJgWLRvB27UJd5
	6ZhqZafyaLX+xb97yurK/IyE07s7ogLVGk5wds4oP1YXrwiwYCITGuU8dAgaFNsSYtW8XU
	vr2vDJ+2YBYFVFYp1K/XcF8t4QjYxq4XTqzFU+y3U5PNWu0iApCNlXPz1SK2Ny8BEksEwr
	Haq22YWGLL6Y965H7nNlmwyRUjioY1ZExLFXwgiO5rZeNW/koqCPjNM8pFd5Vg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=cAaTtxhF;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Hp2iJwzQ;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796904791; a=rsa-sha256;
	cv=pass;
	b=W4MrZP719rG62KJJE0kAf9m7Rrt5be3ukAP10T3F2GcymAFz9EHbjKPFBaRVgS3GPVlgUr
	xRF02epA0sV/oImPZ/8XkWaAXjz/Sr9Im816VwramJ9if1kBrCpuO+RWT4oIftbuarJmFJ
	+vva1K0qgkS5isWczNKuvVc4v2BFwpKtxuHH1EOKYQvZ+C4srOVVSW1s15pPOB0loCMJYO
	31h5m4A4+fVAAZDOoYi+lWmzo3BXbW9tvyh7Vd0quoS+xPdTGzdULHRPn0WK/IGGIAw0nn
	w9e5xvzohLnJ/vFNqe5zyFDYA/D6fOQpYv84ONTPxBT+1ogujFTTQkiGC1jiEQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WdgZsD7PyOS7lQH7O0ZDWqmbMZ8mV+gCh3cKdeBvCc0=; b=cAaTtxhFKD9QET
	kFI3R6LDXxJFfAnnxiXJr9EBKKll4Rc7wQnsxhEtW9dgXujhv20raxxQR5ZqrbjuK6UOjdWsIks9N
	Dbg7jeOEekvRtO/ei0NxJ1f1OtI0/+Y+Ibq5G7mxgKdiygxyRF+VIphm3eEMEbDfnZapLRIbys4k7
	r2Onw/7MJ76H4megSZcm8iCWMA8C6ec6MjExBIIBEtJlxXq7jLnCNH5zffu94AW9I1D2rajWK9Z6D
	81ZtbKTrHN9j/tu6Ia1MlwBWwSgBkZyIdE5Awu3s0ZnTRHS2LDEB7AYRH1G2WVEbRnFzwtixTken0
	mJh1dY+jlfb4Z5EXB39w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHp-0000000Eja5-3tGZ;
	Thu, 10 Dec 2026 11:26:09 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHl-0000000EjTx-2qTi
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:07 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 55DBC205C74;
	Thu, 10 Dec 2026 12:25:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WdgZsD7PyOS7lQH7O0ZDWqmbMZ8mV+gCh3cKdeBvCc0=;
	b=Hp2iJwzQd5J73oL2XwSo21wBfAEIeJ8hqaVEJjS6laJn5HCIQks8wOlkAVBzyEyJdKcl/R
	f3yL5E1J3BNqizkhE5I9cUVJuaifWE6MbaE2j/fDoC6qQ8ewIywc0ze3vlWWDG0EgUo8Lz
	x8RAza6KPEWxtrz3MyqQwB7Qzyn9nqEvfdzvGhmmOldF1JK8uVYnU+vsaO68i0J7TaTzHS
	Z2FIXDKo3DknuIV9yG0S3fzUbNpF7abDWTSIhzFHKyMzpor0EKDIOlaSPWX+uUtVZ3jcDQ
	akntXTOepV4Q/CriavXph0WlCQ5R1DGIKMwV7lgKCpSm7o5naeMpmHyAsrw2tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WdgZsD7PyOS7lQH7O0ZDWqmbMZ8mV+gCh3cKdeBvCc0=;
	b=RAxGgNUY53j3ENp6xBpeEBLqYRW80IGXyMwRLy3kB/zpaOSz3POnoEXN0AUiD0lV2CN4tm
	+rzDvDiJW9Pwp767VWHEgHDOAYgWYmb2Tt+zYfvCZHDsaerCvegWNxkJUmByMBBZmFhvot
	bEGad6cBhhLCGdPHlEa9IjAES1EiHiwViOMBDJNGTb4duYchyP6EV2vmXFSmTWYcul6a8y
	fewMfc55MeCeQOc5CbaGDqQSnewFy1MvKm2+BkQIrVS4elr0YJ+no2K+cSynWMSn7wjwj+
	LvyoNwNQLfIUziJuIleqgvdlDBGFnfMo4HLYRawH5Dygpv9z1zoGtcwzLX330w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901959; a=rsa-sha256;
	cv=none;
	b=fC66u1dOu9aMFuqFqNQAJVox8RLgn6Ftg8oK5Juyk6QBIzGI2spmyesz3nunVk/E15j+85
	rddrqXRrhXnfMlY/MK4+fwH9JZmudivMyQKhVp2fN1kKe6b1oZsWuvFUemwwCUBKcs0+QE
	mO0HgTaiTX7EiakQrsxZSp3P3kwKGTV+xZ/Va1LHRJp1doQUW27IL1P/ZdEogxj1yrAtQD
	If1FiZvN0vA91zWCLV6vuYjSc5HaaOQFiElbAW0H0TCy2xOuGu8ikpLqa8bdYn9WLlGaLK
	0gmvsOpB1OwAPrbnR4WtJbPCoRKfaCkngz6sPYO4Q9mZJthxUDgAwh/jHUezQg==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Thu, 10 Dec 2026 12:25:30 +0100
Subject: [PATCH 10/12] ARM: socfpga: cyclone5: PBL console for the
 preloader
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-10-51c5f0c114f3@pengutronix.de>
References: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
In-Reply-To: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1842;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=AcLGX3lfByUU0G727U8edtKbn5aY/XoP3K2NvxhXBmI=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZUj6tCZHxz/uuI6Z5Jklr/3wjcm7hVte/Me1Fjm4vFT
 cfW3c3pKGVhEONikBVTZFFZWMEn6vHBM3KaCBfMHFYmkCEMXJwCMJGzEYwMG4riU5V9vnlnr/v2
 T6BTy3X1jwtz03gFDjWmmokfctB/z8iw8YTnP9O13RM8UqY/j56x8lO+j1uKnUOVpGHImm/bfTZ
 zAQA=
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032606_005376_00277FA7 
X-CRM114-Status: UNSURE (   8.21  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The preloader that loads barebox in the PBL reports with pr_*(),
    but nothing sets up a console for it: without DEBUG_LL, nothing appears between
    the boot ROM and barebox, not even why no barebox was f [...] 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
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
X-Rspamd-Queue-Id: E0CAD205C6A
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
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: neiuubiqup7sr1dniwge8fjjqnmjdmr5

The preloader that loads barebox in the PBL reports with pr_*(), but
nothing sets up a console for it: without DEBUG_LL, nothing appears
between the boot ROM and barebox, not even why no barebox was found.

With CONFIG_PBL_CONSOLE, set up UART0 for the PBL console after
socfpga_lowlevel_init(), as i.MX boards do in their PBL. Its clock,
l4_sp_clk, comes from the board's pll_config.h like the SD/MMC and
QSPI clocks. The messages of the SDRAM setup in cyclone5-lowlevel.h
stay with puts_ll().

The console makes the preloader about 3.8 KiB larger: for socdk, this
leaves 5.3 KiB of the 60 KiB the boot ROM loads for the stack.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 include/mach/socfpga/cyclone5-lowlevel.h | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/include/mach/socfpga/cyclone5-lowlevel.h b/include/mach/socfpga/cyclone5-lowlevel.h
index 04488c35ac..a6a1be79f6 100644
--- a/include/mach/socfpga/cyclone5-lowlevel.h
+++ b/include/mach/socfpga/cyclone5-lowlevel.h
@@ -11,6 +11,9 @@
 #include <asm/barebox-arm.h>
 #include <mach/socfpga/generic.h>
 #include <debug_ll.h>
+#include <console.h>
+#include <mach/socfpga/debug_ll.h>
+#include <mach/socfpga/cyclone5-regs.h>
 #include <asm/cache.h>
 #include <mach/socfpga/cyclone5-sdram-config.h>
 #include <mach/socfpga/pll_config.h>
@@ -71,6 +74,13 @@ static noinline void start_socfpga_c5_xload_common(uint32_t size,
 
 	socfpga_lowlevel_init(&cm_default_cfg, &io_config);
 
+	if (IS_ENABLED(CONFIG_PBL_CONSOLE)) {
+		void __iomem *uart = IOMEM(CYCLONE5_UART0_ADDRESS);
+
+		socfpga_uart_setup_clk(uart, CONFIG_HPS_CLK_L4_SP_HZ);
+		pbl_set_putc(socfpga_uart_putc, uart);
+	}
+
 	puts_ll("lowlevel init done\n");
 	puts_ll("SDRAM setup...\n");
 

-- 
2.56.0



