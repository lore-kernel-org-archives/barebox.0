Delivery-date: Mon, 07 Dec 2026 09:54:07 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaUU3-007Evs-0S
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 09:54:07 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 9C431201AEF
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 09:54:06 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="Fkyt/LyI";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cKy7GVjB;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796633646;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=yIsMSn9D0DcQptPnxWgg9SW90srXPtUVguLllJAxlzA=;
	b=D/aSyS4xDqMPKVMxmbU9q+R0j3ETDXQ2zSDtFyUN7kBioRxpO2fJmMLNywiHtByxFRgIS3
	s3MmYpzCLGwxdpxnF1HMfYjuevv2A4MxMivm57xzp/N++wN08yGzPa0ECwi5gmemFxdlf8
	Jv0LQntaxPMh3kXJmVhi9iYMmeTGLJvhPYRnFq3549R7q+I8BjlhAvhLByR1djVPOBKuDr
	j7BYfVu49UtHxot/Q6U48zXzW09TTxHLWyGXJxzg3CX2F4YbI1z+ch3UVd/WPKMtLsgBWm
	3lM9NfYIvOsvgtVY7GOHX+k6Nfj/bAuTE5AI7podPua+7+IJOijqrdRzZdz00w==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796633646; a=rsa-sha256;
	cv=none;
	b=BCpZdRx8G0BV8qygzo6LyY4OOZDnuvjbNY2inhKcHugMvHuzlaGFOOCYR11DRWoKGci/w+
	q90qgrpqNtpMwv1jI/azmb6TpR9a3aRashpSdfDPllOv+irNh1OJWLCKeQAIw4imxFzSbV
	EjpiQq2sD0Vtv+U5988XsyvcZpYvlFoOksQu216OAFzBFbysvE6R0zsh3L8P2xty6+VwKR
	x7wo1HWU+simnVRjCDVXHbHYVN5j7dVwjoytUzDGwkWCQYufKqyE6CkS0kw3JC0tAnZMfX
	1zP75R813Qd8NOVcO/a3qxeb8yFCQ8jQjBCvRqbnekCmCodtoMxIjk/IG6Ngvw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="Fkyt/LyI";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cKy7GVjB;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yIsMSn9D0DcQptPnxWgg9SW90srXPtUVguLllJAxlzA=; b=Fkyt/LyIW4iOFU
	7F6SAvggaF8luzhjpGpHmTGwqe5PmrcufxbvBMEPqvyAGlMcr5koLScRXgCCClGMr0P4mvFnYhYER
	HjHiQSDS31pQkmNiCcZNscNZmiatLnYHucYRw1nIbwjzMfy06oyhVGNi/72w4xXCbdMtTKUwNnxUa
	e+KkzbtVkVneS0SxIyT6/od9WZUcQCAPIJciu8BjlkSlkgvx7aYZeNV9iz69GcizOq8xML0OiL5qF
	HGEcBUXvP2qiANXg+IvG+87iCIVEh8xPkM4TwknGv6FLb6QnCXX1I9pFjbkUGKZpZb6UJUE66M98T
	6tG+v6nozjR3UDDXubBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUTA-00000004zPz-0341;
	Mon, 07 Dec 2026 08:53:12 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUT5-00000004zNg-20Zg
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 08:53:08 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1762346f8f.2
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 00:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633586; x=1797238386; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yIsMSn9D0DcQptPnxWgg9SW90srXPtUVguLllJAxlzA=;
        b=cKy7GVjBaxhTBt1Kx4F/K4dzTeqTYmfXCtZO2Qc1o0Nt/b5uAELu977VkB5Xe3+nQI
         W8s142ydGBMYobLTF42uLEgWsK+Dg6bb0DoTwXdFkFTuaCMGF4eYeyBo8K5Bk/PlqnO9
         vWCAqPeKk5VMNu0KcJdosZUDRE4JfHCcbh8DhlOzt6baaco//KEBwDsWHljyyl7airpu
         2jXLeibnzUAyMBuTHywmxjdIzscORHRNdhdEcU5fkBAOuF8i8dfym884XStfEtI1p59M
         ptN0RBb3pP2smN0SojKMcIybzDI8YlvT/n3E6jGAJpCts0gPCvL70THGtWghKq1Xlxlx
         XaGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633586; x=1797238386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yIsMSn9D0DcQptPnxWgg9SW90srXPtUVguLllJAxlzA=;
        b=m35eIpaXNqbkmELnAn5Rqw1W5FgB0yKn318tjvXFAndR4sz+CPA7jnELQMR0UMFmMr
         82cK6m1hbP7nd20/5lfKdR95aJpCHYOgZIS9Z87CYdulLCn87LxflR4sIfmvT9Kmnb6i
         AAMPOj8cRTGcM01ypow1v+J1OHC2qQ/zPl2Uq3yCFNioYCAGkwRaipaxNouXwVHO2PCI
         A9J7EcPCdX6wL8M8HosDl9/AIDFChMcLADPh9tTlk8MmudONqQIoK++AmD/9Z0OGd7X6
         LLwizFc+lL2xrqaA4oO8me6hm8bDFgcnKcZBZUm4yEusFrb2xBk06l61WuHMqoDZ56BS
         4OOA==
X-Gm-Message-State: AB4q+uHMMxHD8DLkxQwfv9owEkotestiaDgneHKuIoBD37R+rJNU8ESt
	sIkwwISO9/P3eistaQZzFqFPc1d4WG1c62gLEkEZkjBx6ZuWdIGjNXiuz4JlfjgdGTA=
X-Gm-Gg: AZFdTZeTBU7mWMhLofIOa1zrbTp+dd7RBNqL/1BiJL+vxNw9LsrQw/fUSUqUmWmyr4V
	v+Ld8Sn2WnjLcLXORpfniCFTIqwfte5x/Z79SETGXASWhLNYduGCJv1ykAc8vWau5778y3SJiHR
	fXVlwnDQpevHuYfMUyC4EbbGYcIqqSYvVmQng7BtMwMZmqXHvNneqR4uaKNkYdLNXuECFrFV6qZ
	lifmccO4+Xd8NWcnGfKIRquAHKZzIe14/IJhmhbGcyFx9t2WppBo/sMf5we57mHOMg50rb5S7Ha
	sqmwkWNHXxeFSTe9AkjQzUEFFvLMC4r3+hQvBIpXavQus5BVdM/GdowFeoC3264/HKAfpK0+Tqy
	84vknyBdhITDVxSVsgj37RN9v91D+j5/dv/qM530ZvSVuOxkDYlW6yHrbl2UzTNxXC5lEv9k2ub
	a4Yg8oXG5QGnCJIkxJnsxNKycDhmRG1PTLoee9dJlVdRGvTS/oz7zA2I5SHDAcBEi25haP5fUW+
	9E2YF+mncflpDSioPx70XU2Byw8E2tycJ3zgFD/WP9EWY6AGtKQYab318zKi+RZ3PxunoQ64KM6
	ff6E4Z1vEA3cnm1TnZakasemk2z2kruVDYn39a8=
X-Received: by 2002:a05:6000:990:b0:4a6:b87:d77f with SMTP id ffacd0b85a97d-4d1e851d92cmr19139616f8f.12.1796633585581;
        Mon, 07 Dec 2026 00:53:05 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm23291931f8f.3.2026.12.07.00.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:53:04 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 3/4] usb: ohci: put the controller into reset from the core driver
Date: Mon,  7 Dec 2026 11:52:55 +0300
Message-ID: <20261207085256.653218-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207085256.653218-1-eagle.alexander923@gmail.com>
References: <20261207085256.653218-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005307_532152_78602F18 
X-CRM114-Status: GOOD (  14.87  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  ohci-at91 writes 0 to the control register in its probe to
    keep the controller in reset until OHCI starts it. The reset is not AT91
   specific: every OHCI glue driver that adds an "ohci" device has to d [...]
    
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42c listed in]
                             [list.dnswl.org]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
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
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42c:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[188.243.23.53:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 9C431201AEF
X-Rspamd-Server: mx1
X-Stat-Signature: m6cq814tdqiutu97mwohpbb5jj4k84ui

ohci-at91 writes 0 to the control register in its probe to keep the
controller in reset until OHCI starts it. The reset is not AT91 specific:
every OHCI glue driver that adds an "ohci" device has to do the same,
otherwise the controller may be left running under a previous owner until
hc_reset() gets to it.

Do it once in ohci_probe(), right after the registers are mapped, and drop
the duplicate write from the AT91 driver. The write in the at91 remove
path stays, as it disables the controller before the clocks are stopped.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/usb/host/ohci-at91.c | 5 -----
 drivers/usb/host/ohci-hcd.c  | 3 +++
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/host/ohci-at91.c b/drivers/usb/host/ohci-at91.c
index 867c0977be..21530b5ecf 100644
--- a/drivers/usb/host/ohci-at91.c
+++ b/drivers/usb/host/ohci-at91.c
@@ -148,11 +148,6 @@ static int at91_ohci_probe(struct device *dev)
 	if (ret < 0)
 		return ret;
 
-	/*
-	 * The USB host controller must remain in reset.
-	 */
-	writel(0, &ohci_at91->regs->control);
-
 	add_generic_device("ohci", DEVICE_ID_DYNAMIC, NULL, io->start,
 			   resource_size(io), IORESOURCE_MEM, NULL);
 
diff --git a/drivers/usb/host/ohci-hcd.c b/drivers/usb/host/ohci-hcd.c
index cf551b3265..3d07abe2e3 100644
--- a/drivers/usb/host/ohci-hcd.c
+++ b/drivers/usb/host/ohci-hcd.c
@@ -1834,6 +1834,9 @@ static int ohci_probe(struct device *dev)
 		return PTR_ERR(iores);
 	ohci->regs = IOMEM(iores->start);
 
+	/* Put the controller into reset until the host is started */
+	writel(0, &ohci->regs->control);
+
 	return usb_register_host(host);
 }
 
-- 
2.56.1



