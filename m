Delivery-date: Fri, 18 Dec 2026 15:39:26 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZ7G-003GcD-2r
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:39:26 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 42505205C5C
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:39:22 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=QulU94JU;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xjoCQvaK;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604762; a=rsa-sha256;
	cv=none;
	b=XDO4yrJ5kjENbzfB8WByyK8atBYb2GrInTvxD7OIP/dok1yH4cUMmMaMrN0fWSGRrW40X1
	iBDPZZxTNVWGN+vfaay5+dNOCYBw+RE/ySY7dPrjjqW4cFbAijQOehx+JK8N6g+KEPm+n+
	srPx3Pez4IaRwEdgOHTBWAtIvqvAoT9uet5A3Y4fn4AvJ8DIww8SxLcfqjKNqai2NVdKCh
	S7Cm6EkUGjHM2EXbjPJZve/V0TdOe7skkhZ9H1rwt6zNIW8FPJcSc3F0Cp5WF3A73sKz5Z
	HVELlZqcrpkozwvxTKT6sh64CWz33n3WPblnMfxokpBd8BXjb3EkksqoqX+8mQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=QulU94JU;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xjoCQvaK;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604762;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=uvSuTqPDb6YKqkEhL7Rdytcgs9I/XPzmJ87IyTBdn3c=;
	b=AotX4Yy3WQ+j+TG9rRD+fnI20AkVu+V26PYsubSQ1OncJ8A3ye/fWScVwFvt6qXAZF1c4D
	x4WEq/FX0dvzsH4Amx5OE6MRuN66VQHRI+/hGCuDDLP9y4520MoG4/rlKrYVT+DBrfD5Gz
	g9i4VrXcIlCtcRJ5iXl/RxpVHtnsV+qZxKri72d3Nwn636Lsh67CT+YzqgKXRghI0KC4rW
	eR19GIDvnCZ/8uYZgiP+KlS6qUaVpT1BMbM1e8I36p8HXqBSGowQ48BP8PqW2XDhYggnxk
	SfAb/SPqHB/aDs7tG5GSgSnJT8mDgXgnz3YaI9ePr8cahEgYHt1RDzvo6WZBDQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uvSuTqPDb6YKqkEhL7Rdytcgs9I/XPzmJ87IyTBdn3c=; b=QulU94JURBwlsV
	BeCrnQgXvf6NchqQKU1nRedfeDouCswnAyF/SkIt7MIhDYuTYpzIbBQzLdYNLaxDXD67uJmfvu1pM
	AJXGOfHKJS78W1/XajfL5J7yBJ0vgSOiA/EjxCTb34syZrvjPY7xLAB6XH1EHUUldR8Qlh2Hpp3FG
	wsApIB7HtE0RQ6XYh9zn+miDJicXnXzSL5azdLyTPkwF8+0gLvAOzkgBsn798gGCJxGrLsO0Vbbqg
	OQiEgnC6pq6lXeL9rFE1deWpKTSDWTQJ9QX5XX0INjvdIE9f2fdBLlj4uvc0hqQYTNuMUTMkavINT
	0+3/xlt1PgPAd+MsmpGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6b-00000002nKS-3g8G;
	Fri, 18 Dec 2026 14:38:45 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6V-00000002nCn-1qaB
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:38:42 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-49412eb1474so1323354f8f.3
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604717; x=1798209517; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uvSuTqPDb6YKqkEhL7Rdytcgs9I/XPzmJ87IyTBdn3c=;
        b=xjoCQvaKgMyZcDCy0hF/7/sv5EF/BxBpBPuuR6bEuhseO0dMxQyu8jTrnFcgC6Xuwp
         w77HdZBC0jAjY7GqJXT0US1xcn+V/Cl+zGi4/ffjq9j86cUdROjJvXhd2V0w5OJmm/HS
         NTceYP3h/BIHC9PK6t6UuYNgaBRYtdZLyvFaj6PrwJqpk55FZdbXw4/hwkNOOFQ7lYWk
         SDT38hvj+3gyZ3vStzrPN/NAExjB0WW+1XRrLrm2T354v0+3uSHyhdFPeWxSge/XGWsE
         7LMKCdoW/oU8qFYdNjcPl6Lfy+D7fex4G6Do0fwMlL6CR3GRgN0sGh0csHxahZVl6z2r
         fGwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604717; x=1798209517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uvSuTqPDb6YKqkEhL7Rdytcgs9I/XPzmJ87IyTBdn3c=;
        b=ZpnnR5OJzmCGgPjfxhok/zLG9e7I8dUI8R25eQHbg0pSFePYrKblCK9C2G5QdAgDU6
         X5C5H+WQGJR1voolgsAtJPkwuKoDULV704640KDqPGCNifvzxKJ+6C1DZ4/TXboVAVbW
         seAOhyucrWN2Pkjh1KtZmC8LbykvvSbNu6eYJ03YBWn5zr83GXpr286kqNF9NyumjDJ3
         lHtTcvBP/uu8UBGkhWfJMSOh/g0c1Eeo4nAjkl3XsCIVDNvAlSN5aTjcJNgeMsfEy2Md
         Pn70Vtktv+JNWNquNOyCJAnHGGyZA74hWo1uBkKlbMFwqcfIm1ht4dPqFpCvHy4gqPlH
         Mamg==
X-Gm-Message-State: AB4q+uGMIt2yQ2eZFQwUGQfL1u3basmcAcalEeZHUq+KuDCjuB6/8J06
	1GyhvQLOFghfxrhwXYSMud2j8MNznKD8OLT7gAhQckbKXaMjeR8AZ1aME8sTqTGb
X-Gm-Gg: AZFdTZc2HcfTBkrA4d+e4AvhQL4OobX+LkcNgLfI+YNh27f5KdeK/gI72KUvDaTM5oO
	fPrjo3/5Dv6eCrtfIiO5hMU23N7ae+IPtX6Njq42hysMCo0isiowKqmxVe9yu8br3C21TWaBQnd
	fE87FEQ6W0vgwmVORnQBOeoo8ZsmEAIaLfWqA98edm9rgsKieGl/RiXax45a8xaGkJxLCFE2mGa
	blVS6hVjwAbEHK1W6oWdyDmE8sy9YAocXAAdsRJbHGYqDIQDGEjYKNHhFNZ6TuvPB9kIFZyL6Zl
	1VBtnCNO1FITioQgyIJMnCopwjs/JPCz3z1H0RcgUVsYkPtBpejKic7FHPToUvzkTAX6pFqsdpk
	zjTQHcLk1ER2IPoswekdMikheWqDig0gK/iYNSei85+rXJcWFMx3+xfNwheT+xSzNoT34T+U/mt
	/itN5N2px6vfN+Uw+Ur+TmXTLugHtP+IA843VuDTaF80EBXNB6PBmKVhO6w9VoSyRppXbdSSy7O
	k5o5zgng2XiDJDUeD5lnbAg4Xk66AR15PfW7upkULqPmTgXGWwTevxpM2izryEEbkM4s6MdMbBl
	eKOfaFhhkOQ4P7F5xFPdGcd+7OM2eSOpUHzQ+1NjJ4QVgHvCVtK9SzXp1TNJQvXcGvHGoagdfuT
	zf7t0a1hYbKmpc1o=
X-Received: by 2002:a05:6000:1886:b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4ed710a32b9mr4346541f8f.26.1797604717389;
        Fri, 18 Dec 2026 06:38:37 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm9629474f8f.6.2026.12.18.06.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:38:36 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 07/13] MIPS: XBurst: gate the DEBUG_LL driver choice on the CPU
Date: Fri, 18 Dec 2026 17:38:14 +0300
Message-ID: <20261218143820.2840195-8-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063841_411869_A30805B7 
X-CRM114-Status: UNSURE (   9.53  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The "DEBUG_LL driver" choice offers a JZ4750D and a JZ4780
    UART, but neither entry depends on the CPU model, so a random configuration
    can pick the driver of the other SoC. With BOARD_CI20=y (CPU_JZ47 [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:429 listed in]
                             [list.dnswl.org]
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [185.119.3.191 listed in zen.spamhaus.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 42505205C5C
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_XBL(1.00)[185.119.3.191:received];
	RECEIVED_SPAMHAUS_CSS(1.00)[185.119.3.191:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.191:received];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	R_SPF_ALLOW(0.00)[+mx:c];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::429:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: gkndyqrx1zx674jsaij7asjau583bqro

The "DEBUG_LL driver" choice offers a JZ4750D and a JZ4780 UART, but
neither entry depends on the CPU model, so a random configuration can
pick the driver of the other SoC. With BOARD_CI20=y (CPU_JZ4780) a
DEBUG_JZ4750D_UART=y selection is accepted, and the build then fails in
arch/mips/include/asm/debug_ll_ns16550.h with

  #error DEBUG_LL_UART_ADDR is undefined!

because the JZ4750D UART base is only defined in mach/jz4750d_regs.h,
which is built for CPU_JZ4755 only.

Make the choice entries depend on the matching CPU, so that the driver
selected in the choice always has a base address.

Fixes: 102676feb218 ("MIPS: port all mach* to multiimage")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/mips/mach-xburst/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/mach-xburst/Kconfig b/arch/mips/mach-xburst/Kconfig
index 954e295fd1..0ee557c1d8 100644
--- a/arch/mips/mach-xburst/Kconfig
+++ b/arch/mips/mach-xburst/Kconfig
@@ -28,9 +28,11 @@ choice
 	prompt "DEBUG_LL driver"
 
 config DEBUG_JZ4750D_UART
+	depends on CPU_JZ4755
 	bool "JZ4750D Debug UART"
 
 config DEBUG_JZ4780_UART
+	depends on CPU_JZ4780
 	bool "JZ4780 Debug UART"
 
 endchoice
-- 
2.56.1



